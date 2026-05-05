FC      ?= gfortran
OPT     ?= -O2 -fopenmp
FFLAGS  := $(OPT) -std=f2008 -ffree-line-length-none -fimplicit-none \
           -Wall -Wno-unused-dummy-argument -Wno-maybe-uninitialized \
           -Jmod
LDFLAGS := $(OPT)

BIN     := ../bin/caldera
MODDIR  := mod

OBJS := \
  kinds.o \
  constants.o \
  properties/water_iapws.o \
  properties/fuel_props.o \
  correlations/dittus.o \
  correlations/boiling.o \
  correlations/chf_w3.o \
  correlations/friction.o \
  solver/tridiag.o \
  solver/conduction.o \
  solver/channel_state.o \
  solver/axial_march.o \
  solver/transverse_mix.o \
  solver/point_kinetics.o \
  io/input_parser.o \
  io/report.o \
  driver.o

all: $(BIN)

$(BIN): $(OBJS) | ../bin
	$(FC) $(LDFLAGS) -o $@ $(OBJS)

../bin:
	mkdir -p ../bin

%.o: %.f90 | $(MODDIR)
	$(FC) $(FFLAGS) -c $< -o $@

$(MODDIR):
	mkdir -p $(MODDIR)

clean:
	rm -f $(OBJS) $(MODDIR)/*.mod $(BIN)

.PHONY: all clean
