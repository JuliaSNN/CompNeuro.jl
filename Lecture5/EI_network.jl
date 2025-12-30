using DrWatson
findproject(@__DIR__) |> quickactivate
using Revise
using Makie, GLMakie
using CompNeuro

## AdEx model
function EInetwork!(du, u, p, t)
    function G(x, ; θ=p.θ, β=p.β) 
        if x < 0
            return x
        # elseif x > θ +1/β
        #     return 1
        else 
            return β*(x-θ)
        end
    end

    @unpack τw, τu, JEE, JEI, JIE, JII, E_ext, I_ext, β, θ = p
    du[1] =(-u[1] + G(JEE*u[1] - JEI*u[2]))/τu + E_ext
    du[2] =(-u[2] + G(JIE*u[1] - JII*u[2]))/τw + I_ext
end


# Initial condition
u0 = [.5, .5]  # Initial membrane potential
tspan = (0.0, 400.0)

# Parameters
p = (
    τu=1.0,
    τw=1.0,
    JEE=3,
    JEI=1.5,
    JIE=1.5,
    JII=1.5,
    E_ext=0.5,
    I_ext=0.5,
    β = 1,
    θ = 0.
)


fig = Figure(size=(1200, 900))
ax1 = Axis(fig[1, 1], xlabel="Exc", ylabel="Inh", title="dw")
pp = CompNeuro.phase_plane(EInetwork!, p; u_range=0:0.1:1, w_range=0:0.1:1)
plot_phaseplane!(pp, ax1)
fig





##

@info "Rendering figure... "
fig = Figure(size=(1200, 900))
sl_x = Slider(fig[2,1][2, 1], range = -80:0.01:-40, startvalue = -60)
sl_y = Slider(fig[2,1][1, 2], range = -40:0.01:100, horizontal = false, startvalue = 6)
ax1 = Axis(fig[1, 1], xlabel="Time", ylabel="Value", title="AdEx Neuron Model")
ax2 = Axis(fig[2, 1][1,1], xlabel="u", ylabel="w", title="Phase plane",)
panel = fig[2,1][1, 3]

sg = SliderGrid(
    panel[1,1],
    (label = "JRR", range = -70:1:-40, format = "{:.1f}mV", startvalue = -55),
    (label = "V Leak", range = -70:1:-50, format = "{:.1f}mV", startvalue = -65),
    (label = "τ_w", range = 0:1:200, format = "{:.1f}ms", startvalue = 155),
    (label = "b", range = 0:1:100, format = "{:.1f} nA", startvalue = 20),
    (label = "a", range = -5:0.1:20, format = "{:.1f} nS", startvalue = 0),
    (label = "I_ext", range = 0:1:200, format = "{:.1f} nA", startvalue = 0),
    (label = "A Impulse", range = 0:1:50, format = "{:.1f} nA", startvalue = 0),
    (label = "T impulse", range = 0:1:250, format = "{:.1f} ms", startvalue = 0),
    width = 350,
    tellheight = false)

button_state = Observable(false)
button_color = :lightblue
button = panel[2, 1] = Button(fig, label = "Current Impulse", buttoncolor = lift(x->x ? :red : :lightblue, button_state))

on(button.clicks) do n
    global button_state[] = !(button_state[])
end

sl_vr, sl_vl, sl_tw, sl_b, sl_a, sl_ext, sl_Aimpulse, sl_Timpulse = sg.sliders
@lift begin 
    p0 = @update p begin
        V_reset = $(sl_vr.value)
        V_L = $(sl_vl.value)
        τw = $(sl_tw.value)
        b = $(sl_b.value)
        a = $(sl_a.value)
        A = $(sl_Aimpulse.value)
        I_ext = $(sl_ext.value)
        spike_times = Float64[]
        t_impulse = $(button_state) ? $(sl_Timpulse.value) : -1.0
    end
    u0  = [$(sl_x.value), $(sl_y.value)]
    solution = run_model(p0, u0, adex!, (0, 300.0), u_range=-80:-40, w_range=-40:100, reset_cb=cb)
    fig = CompNeuro.plot_solution(solution, ax1, ax2)
end
display(fig)

@info "Done rendering figure. Interact with sliders and button to change parameters. Use Ctrl+C to stop."

##
while true
    sleep(10)
    fig
end
#

dudw = (x,y,n)-> begin
#             z = zeros(2)
#             u0 = [x, y]
#             func(z, u0, p, 0.0)
#             z[n]
# end


# fig = Figure(size=(1200, 900))
# u_range = 0:0.01:1
# w_range = 0:0.01:1
# dw = zeros(length(u_range), length(w_range))
# du = zeros(length(u_range), length(w_range))
# for i in eachindex(u_range)
#     for j in eachindex(w_range)
#         x0 = u_range[i]
#         y0 = w_range[j]
#         dw[i,j] = dudw(x0,y0, 2)
#         du[i,j] = dudw(x0,y0, 1)
#     end
# end
# ax1 = Axis(fig[1, 1], xlabel="urange", ylabel="wrange", title="dw")
# ax2 = Axis(fig[2, 1], xlabel="urange", ylabel="wrange", title="du")
# hm1 = heatmap!(ax1, u_range, w_range, dw'; colormap = :viridis)
# hm2 = heatmap!(ax2, u_range, w_range, du'; colormap = :viridis)
# Colorbar(fig[1, 2], hm1, flipaxis = false)
# Colorbar(fig[2, 2], hm2, flipaxis = false)


# fig