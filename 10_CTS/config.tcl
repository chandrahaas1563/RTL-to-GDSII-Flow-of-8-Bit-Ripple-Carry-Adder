## To ensure that sufficient analysis views are active
set_analysis_view -setup {worst} -hold {best}

## GigaOpt technology for the postRoute flow.
setAnalysisMode -analysisType onChipVariation -cppr both
setNanoRouteMode -drouteUseMultiCutViaEffort "high"

## Configure library cells for CTS to be used
set_ccopt_property buffer_cells {bufbd1 bufbd2 bufbd3 bufbd4 bufbd7 bufbda bufbdf bufbdk}
set_ccopt_property inverter_cells {invbd2 invbd4 invbd7 invbda invbdf invbdk}
setRouteMode -earlyGlobalMaxRouteLayer 4

## Define route types to binds a non-default routing rule, preferred routing layers, and shielding specification together
create_route_type -name leaf_rule -top_preferred_layer 2 -bottom_preferred_layer 1 -preferred_routing_layer_effort high
create_route_type -name trunk_rule -top_preferred_layer 3 -bottom_preferred_layer 2 -preferred_routing_layer_effort high

## Specify that the route types defined above will be used for leaf, trunk, and top nets
set_ccopt_property -net_type leaf   route_type leaf_rule
set_ccopt_property -net_type trunk  route_type trunk_rule
set_ccopt_property -net_type top    route_type trunk_rule

## Set the primary delay corners
set_ccopt_property primary_delay_corner max_delay
set_ccopt_property route_type_autotrim false
