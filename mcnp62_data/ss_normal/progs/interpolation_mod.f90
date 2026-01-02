Module interpolation_mod
!
  Implicit None
!
  Private
  Public iuni
!
Contains
!
  SUBROUTINE IUNI(N,X,Y,IORIN,IOREX,X0,Y0,IPT)
!
    Use iso_fortran_env, Only : int32, int64, real32, real64
!
    Implicit None
!
! Integer lengeths
!
    Integer, Parameter :: intsp = int32
    Integer, Parameter :: intdp = int64
!
! Real lengths
!
    Integer, Parameter :: realsp = real32
    Integer, Parameter :: realdp = real64
!
! Default integers and reals and special integer
!
    Integer, Parameter :: ikind  = intsp
    Integer, Parameter :: rkind  = realdp
    Integer, Parameter :: sikind = intdp
! 
! Subroutine IUNI uses a 1st or 2nd order Lagrangian interpolation (IORIN)
!     or extrapolation (IOREX) for a monovariate function Y = F(X)
!     
!     N (Input) - Number of grid points in independent variable
!     X (Input) - Independent variable array
!     IORIN (Input) - Order for interpolation (must be 1 or 2)
!     IOREX (Input) - Order for extrapolation (must be 1 or 2)
!     X0 (Input) - X-value to interpolate function at
!     Y0 (Output) - Interpolated result
!
! This is modified version of IUNI from Langley Math Library 
!
! Integers
    Integer(KIND=ikind), intent(in)    :: N, IORIN, IOREX
    Integer(KIND=ikind), intent(inout) :: IPT
    Integer(KIND=ikind)                :: IOR, IEX, J, L
!
! Reala and Real arrays
    REAL(KIND=rkind), intent(in)  :: X(N), Y(N), X0
    REAL(KIND=rkind), intent(out) :: Y0
    REAL(KIND=rkind)              :: FACT, V1, V2, V3, DXL10, DXL20, DXL21, YY1, YY2
!
! Initialize output
    Y0 = 0.0_rkind
!
! Checks on interpolation orders
    IF ((IORIN.NE.1).AND.(IORIN.NE.2)) THEN
       STOP 'In IUNI_NEW, IORIN must be 1 or 2'
    END IF
    IF ((IOREX.NE.1).AND.(IOREX.NE.2)) THEN
       STOP 'In IUNI_NEW, IOREX must be 1 or 2'
    END IF
!
! Search for IPT out of bounds
    IF (IPT.LT.1) IPT = 1
    IF (IPT.GT.N) IPT = N
!
! Initialize order to extrapolation order
    IOR = IOREX
!
! Check for extrapolation (we are extrapolting if IEX = 0)
    IEX = 1
    IF (X0.LE.X(1)) THEN
       IPT = 1
       IEX = 0
    ELSE IF (X0.GE.X(N)) THEN
       IPT = N-1
       IEX = 0
    END IF
!
! Do search algorithm to find IPT if we are not extrapolating (IEX = 1)
    IF (IEX.EQ.1) THEN
!
! Set order to interpolation order
       IOR = IORIN
!
! If X0 > X(IPT) => Forward search - this returns IPT after X, so reduce IPT after the search
       IF (X0.GT.X(IPT)) THEN     
          DO WHILE (X0.GT.X(IPT))
             IPT=IPT+1
          END DO
          IPT=IPT-1
!
! If X0 <= X(IPT) => Backward search - this returns IPT before X
       ELSE    
          DO WHILE (X0.LT.X(IPT))
             IPT=IPT-1
          END DO
       END IF
!
    END IF
!
! For linear interpolation/extrapolation
    IF (IOR.EQ.1) THEN
       FACT = (X0-X(IPT))/(X(IPT+1)-X(IPT))
       Y0=Y(IPT)+(Y(IPT+1)-Y(IPT))*FACT
       RETURN
!
! For quadratic interpolation/extrapolation
    ELSE IF (IOR.EQ.2) THEN
       L = IPT-1
       IF ((IPT.GT.1).AND.(IPT.LT.N-1)) THEN
          IF ((X0-X(IPT-1)).GE.(X(IPT+2)-X0)) L = IPT
       END IF
       IF (L.LT.1) L = 1
       IF (L.GT.N-2) L = N-2
       V1 = X(L) - X0
       V2 = X(L+1) - X0
       V3 = X(L+2) - X0
       DXL10 = X(L+1)-X(L)
       DXL21 = X(L+2)-X(L+1) 
       DXL20 = X(L+2)-X(L)
       YY1 = (Y(L)*V2-Y(L+1)*V1)/DXL10
       YY2 = (Y(L+1)*V3-Y(L+2)*V2)/DXL21
       Y0  = (YY1*V3-YY2*V1)/DXL20
    END IF
!
    RETURN
  END SUBROUTINE IUNI
!
End Module interpolation_mod
