# gait1018_TTA_r

2D model (10 degrees of freedom, 15 muscles) with a right transtibial amputation and a rigid socket.
Based on `gait1018`; the prosthesis is based on `RJGP2023_Amputee_r.osim` (GenericAmputeeModel2023_Right).

| Body | Mass [kg] | Source |
|---|---|---|
| `tibia_r` (residual limb) | 1.529 | 50 % of the gait1018 shank mass and length, same proportions as the 3D model |
| `socket_r` | 0.811 | 3D model, welded to `tibia_r` |
| `pylon_r` | 0.180 | 3D model, welded to `socket_r` |
| `calcn_r` (prosthetic foot) | 0.583 | 3D model, one rigid body on a pin joint |

Total mass is 60.75 kg (gait1018: 62 kg).

- Lengths are scaled so knee-to-ankle length equals the intact side (0.416 m). Device masses are not scaled.
- `soleus_r`, `gastroc_r` and `tib_ant_r` are removed.
- The foot is named `calcn_r` because PredSim looks up that name. Contact spheres are identical to the intact side.
- Ankle stiffness (490 Nm/rad) and damping (12 Nms/rad) are in `settings_gait1018_TTA_r.m`. They represent a generic ESAR foot: the 600 Nm/rad and 15 Nms/rad of Zmitrewicz et al. 2007 (doi:10.1016/j.jbiomech.2006.07.009, 75 kg model), scaled by body mass.
- The same stiffness applies in plantarflexion and dorsiflexion. Real feet are softer in plantarflexion (heel loading) than in dorsiflexion (forefoot loading), see Tacca et al. 2024 (doi:10.3389/fresc.2024.1290092).

Deviations from the 3D model:
- Socket center of mass is above its origin (+y), around the residual limb, as in `socket.stl`. The 3D model has it below (-0.0958 m).
- Inertias of socket, pylon and foot are computed from the meshes (uniform density) about the center of mass. In the 3D model, those of socket and pylon match values about the body origin, and the smallest foot inertia is about the flexion axis (z) instead of the long axis (x).

To free the socket later, replace the weld joint `socket_interface_r`, and use a new model name so PredSim does not reuse old files.
