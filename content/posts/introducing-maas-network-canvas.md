+++
date = '2026-12-18T09:00:00+01:00'
draft = false
title = 'Introducing MAAS Network Canvas'
toc = false
+++

## Introducing MAAS Network Canvas

Hello everyone,

I built a small browser-based tool for planning MAAS network topologies: [MAAS Network Canvas](https://designer.maas.r00ta.com). I wanted a place to sketch out how the pieces fit together, check the design, and then turn it into something I can use with MAAS.

A MAAS network can involve quite a few related objects: fabrics, VLANs, spaces, subnets, IP ranges, and the rack controllers serving DHCP. The Canvas puts those relationships on one diagram, so you can work through the topology before creating the objects.

## Designing the topology

Add components to the canvas and connect them to show how the network is arranged. The editor supports fabrics, VLANs, spaces, subnets, IP ranges, rack controllers, and switches. Select a component to edit its settings; the design panel reports validation errors and warnings as you go.

Switches are there for context only. MAAS doesn't model physical switches as network resources, so they aren't created in MAAS and appear only as comments in the generated exports.

The current design is saved in your browser's local storage. You can also save it as a versioned JSON file and import it later or share it with someone else.

## Exporting the design

When the topology is ready, export it as either a MAAS CLI script or Terraform configuration using the `canonical/maas` provider. The Canvas generates the files; it does **not** connect to MAAS or make changes for you. You can review the output, then run the CLI script or use Terraform to apply it.

A couple of MAAS details are worth keeping in mind:

- Rack controllers in the design must already exist. For MAAS-managed DHCP, the selected rack controller also needs an interface attached to that VLAN.
- MAAS records a DHCP relay VLAN relationship but doesn't run the relay service. Configure a router or another relay agent to forward DHCP requests.
- The Terraform provider doesn't expose every field. For example, subnet descriptions and `managed=false` aren't applied by the Terraform export; the generated configuration warns about these cases. The MAAS CLI export supports them.

Check the validation messages and generated warnings before applying anything.

## Try it

You can open [designer.maas.r00ta.com](https://designer.maas.r00ta.com) and start with the example topology, or build one from scratch. I hope it makes planning a MAAS network a little easier.
