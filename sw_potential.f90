program square_well
    implicit none
    double precision :: r, sigma, epsilon, lambda, u_r

    ! Parameters for a typical liquid metal system
    sigma = 3.0d0   ! Hard core diameter
    epsilon = 1.0d0 ! Well depth
    lambda = 1.5d0  ! Well width factor

    print *, "Distance (r)", "   ", "Potential u(r)"
    print *, "-----------------------------------"

    do r = 0.5d0, 5.0d0, 0.5d0
        if (r < sigma) then
            u_r = 1.0d30 ! Infinite repulsion (Hard Core)
        else if (r >= sigma .and. r < (lambda * sigma)) then
            u_r = -epsilon ! Attraction (Well)
        else
            u_r = 0.0d0 ! No interaction
        end if
        print '(f10.2, f15.2)', r, u_r
    end do

end program square_well
