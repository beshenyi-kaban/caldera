!> Numeric kind parameters used across the solver.
!> All physics is done in double precision; single precision (sp) is
!> exposed only for I/O buffers and legacy report formats.
module kinds
   use, intrinsic :: iso_fortran_env, only: real32, real64, int32, int64
   implicit none
   private
   public :: sp, dp, i4, i8

   integer, parameter :: sp = real32
   integer, parameter :: dp = real64
   integer, parameter :: i4 = int32
   integer, parameter :: i8 = int64
end module kinds
