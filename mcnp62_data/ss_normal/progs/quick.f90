Program quick
!
  Use iso_fortran_env, Only : int32, int64, real32, real64
  Use interpolation_mod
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
! Local Variables
!
  Integer(KIND=ikind) :: db_number, i, LU, number_rays, idum, gender, colon, slash, IPT
!
  Real(KIND=rkind) :: rdum, lX, lY
  Real(KIND=rkind), Allocatable, Dimension(:) :: THK, Thick, IE, logX, logY
  Real(KIND=rkind), Allocatable, Dimension(:,:) :: E
!
  Character(LEN=64) :: cnum
  Character(LEN=1024) :: FILE, line, Thick_File
!
! Start of Program
!
  Call GET_COMMAND_ARGUMENT ( 1, cnum )
  Read ( cnum, * ) db_number
  Call GET_COMMAND_ARGUMENT ( 2, Thick_File )
  Call GET_COMMAND_ARGUMENT ( 3, cnum )
  Read ( cnum, * ) number_rays
!
! Allocate memory
!
  Allocate ( E(db_number,2) )
  Allocate ( THK(db_number) )
  Allocate ( Thick(number_rays) )
  Allocate ( IE(number_rays) )
!
! Read the database at 10, 20, 30, 40, and 50 g/cm^2
!
  THK = [ 10.0_rkind, 20.0_rkind, 30.0_rkind, 40.0_rkind, 50.0_rkind ]
!
  Do i = 1, db_number
!            123456789012345678901234567890
     FILE = "db_nn.E"
     Write ( FILE(4:5), '(i2.2)' ) i
     Open ( newunit=LU, file=FILE, status='old' )
     gender = 1
     Do
        Read ( unit=LU, fmt='(a)', end=1 ) line
        colon = index ( line, ':' ) + 1
        slash = index ( line, '/' ) - 2
        If ( colon .gt. 0  .and.  slash .gt. 0 ) Then
           Read ( line(colon:slash), * ) E(i,gender)
           gender = gender + 1
           If ( gender .eq. 3 )  Then
              Exit
           End If
        End If
     End Do
1    Continue
     Close ( unit=LU )
  End Do
!
! Read the X interpolate
!
  Open ( newunit=LU, file=Thick_File, status='old' )
  Read ( unit=LU, fmt=* )
  Read ( unit=LU, fmt=* )
  Read ( unit=LU, fmt=* )
  Do i = 1, number_rays
     Read ( unit=LU, fmt=* ) idum, rdum, Thick(i)
  End Do
  Close ( unit=LU )
!
! Interpolate the Y and print the answer
!
  Do gender = 1, 2
!
     IPT = 1
     logX = log10 ( THK )
     logY = log10 ( E(:,gender) )
     Do i = 1, number_rays
        lX = log10 ( Thick(i) )
        Call IUNI ( db_number, logX, logY, 2, 2, lX, lY, IPT )
        IE(i) = 10.0_rkind ** lY
     End Do
!
     If ( gender .eq. 1 ) Then
        Write ( *, * ) 'Male average  : ', sum(IE) / number_rays
     Else
        Write ( *, * ) 'Female average: ', sum(IE) / number_rays
     End If
!
  End Do
!
End Program quick
