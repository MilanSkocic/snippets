program physics
    implicit none
    real :: mass, vel, ke

    mass = 10.0 ! mass of object
    vel = 5.0
    call calc_energy(mass, vel, ke)
    print *, "Kinetic Energy:", ke

contains
subroutine calc_energy(m, v, energy)
    real, intent(in) :: m, v
    real, intent(out) :: energy
    energy = 0.5 * m * v**2
end subroutine calc_energy

end program physics
