!> Physical and engineering constants. SI units throughout unless the
!> identifier carries an explicit suffix (e.g. _BAR, _MPA, _DEGC).
!>
!> NOTE: The IAPWS-IF97 reference state is at the triple point of water
!> (T = 273.16 K, p = 611.657 Pa). We follow that convention.
module constants
   use kinds, only: dp
   implicit none
   private

   ! Universal
   real(dp), parameter, public :: PI       = 3.141592653589793_dp
   real(dp), parameter, public :: G_GRAV   = 9.80665_dp        ! m/s^2 standard
   real(dp), parameter, public :: R_UNIV   = 8.314462618_dp    ! J/(mol K)
   real(dp), parameter, public :: SIGMA_SB = 5.670374419e-8_dp ! W/m^2/K^4

   ! Water / steam reference
   real(dp), parameter, public :: M_H2O    = 18.01528e-3_dp    ! kg/mol
   real(dp), parameter, public :: T_TRIPLE = 273.16_dp         ! K
   real(dp), parameter, public :: P_TRIPLE = 611.657_dp        ! Pa
   real(dp), parameter, public :: T_CRIT_H2O = 647.096_dp      ! K
   real(dp), parameter, public :: P_CRIT_H2O = 22.064e6_dp     ! Pa

   ! Convenience
   real(dp), parameter, public :: ZERO_C_IN_K = 273.15_dp

   ! Delayed neutron data, U-235 thermal (Keepin)
   ! lambda_i (1/s) and beta_i; total beta_eff supplied per-problem.
   real(dp), parameter, public :: LAMBDA_DN(6) = &
        [0.0124_dp, 0.0305_dp, 0.111_dp, 0.301_dp, 1.140_dp, 3.010_dp]
   real(dp), parameter, public :: BETA_DN(6) = &
        [0.000215_dp, 0.001424_dp, 0.001274_dp, &
         0.002568_dp, 0.000748_dp, 0.000273_dp]

   ! Prompt neutron generation time, default LWR
   real(dp), parameter, public :: LAMBDA_PROMPT = 2.0e-5_dp    ! s

end module constants
