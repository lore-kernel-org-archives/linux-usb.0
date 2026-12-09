Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816907;
	b=BNzMkyqxuvLqwbB0ABeRI4Fpw8IWnqtgE66BOEn9nvIA5S8UMK4eiuITrYmDoK/S5qwb
	 QxCeFWQw7GCT+grm/UYVHsw84rImh7CPiJkc/j/Ena7DivSm1GW7GKjfsmjvnudRlyy97
	 dDwDGWT6JCbXtJTenmncMYK+OWgs8R1xY181GXaSRyDvIJh5W7nIWhKtR55wc4vjJNCyg
	 KsT9CvocG9WfxYsShtEHlOKyyYlICikPqhWQTb1Ep1xosHgaE8ZAKZ/WbXA3/RHrSpk3W
	 4ZY99bUF+JD8Rjb4hzzy4CpcX9yeeir1+VMB88jEIHqelh+/Piok8Snui91q2bUxLBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816907;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+p6+9fYCYbeYMCNSyXXJt+Ax4QlZQNjQICuJRiwcvJU=;
	b=VnoNohEBC7CISzUM8ESiz48CCrPTVwch2k3TbrZodZm9C4eyPGZ0GWXCVnEmhJUuuCIN
	 fcKxNqYlWez0fiJdbi9akJHGnaFxxRG79tBQ7QdBrtnM8nx32pe52dZaCkxFoIBpIwTWQ
	 g0ulxmncJERJpw9cmIOw9zxbK8o34YNx/KiwHVmGaaXMZQ1C28QPF77VafZHKLcspU631
	 bS4mSfmykThMgaG1D7teXjKZwTjUXsRIglBuO9nff1fF2A0goSDqpxiQH1hIMw6KzVBc/
	 4zvxSItqePqre+gjfL3ml91RXJkODdze+ZV83/CukqKvTyy+uxtqEYJsixgeub3JeRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SQUZTuZK;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 691C9606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 11:48:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 691C9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SQUZTuZK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796816906; x=1828352906;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=YfsUdQ6xIp76cZneRUXnsF/ApZEH1FvDEkmm0itES2A=;
  b=SQUZTuZKYskoOTn6SunBQ8SHmGCLR3ZqAGda404auGWgQErYDiQ29X8f
   siWJbsVH8gqsZoVtttBqV5upqas/hjlwUrlurJPHVTMhkyU3Z7j8cgvqc
   tCiXgiUofkN++4r8zsfMOcwpzR6aCOz5pvLF9xoN8uftr6d4NYZXk/D8y
   klNeROx/oTMOE2+dbkAFC/tMm3n8EMGzjfFrhoRmtCTp/umYkTuU3nt7V
   500D2BXIDoS09Tat6O/hS7bFSf4w6rFK3uAtfrK6oXNtvBSSGUn7FGTUC
   FAa0LY+MLBEkuRQ/7LhT2cGRf5mkvXDH/tOFbd/+PHuYhZkaNHiscYULH
   Q==;
X-CSE-ConnectionGUID: C8TEAkKzSUCnl5fRVfxmtg==
X-CSE-MsgGUID: 5k1iZNIISM6UVTg27aRgug==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="540242"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="540242"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:48:26 -0800
X-CSE-ConnectionGUID: Gu6HOBnxRUuUn/Y9Ka712A==
X-CSE-MsgGUID: HybmbY2QQFGi/H0F7wstDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15389466"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa002.fm.intel.com with ESMTP; 09 Dec 2026 03:48:24 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id ABA0F99; Wed, 09 Dec 2026 12:48:22 +0100 (CET)
Date: Wed, 9 Dec 2026 12:48:22 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: mark@marktrompell.de
Cc: Mika Westerberg <westeri@kernel.org>,
	Andreas Noever <andreas.noever@gmail.com>,
	Yehezkel Bernat <YehezkelShB@gmail.com>, linux-usb@vger.kernel.org,
	intel-gfx@lists.freedesktop.org, Imre Deak <imre.deak@intel.com>
Subject: Re: thunderbolt/i915: daisy-chained display stuck with 0 modes after
 failed DP tunnel BW allocation (Meteor Lake)
Message-ID: <20261209114822.GK210128@black.igk.intel.com>
References: <46fb2e243ee98b57ecac485ac7072788@marktrompell.de>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <46fb2e243ee98b57ecac485ac7072788@marktrompell.de>

Hi,

On Wed, Dec 09, 2026 at 11:10:06AM +0100, mark@marktrompell.de wrote:
> Hi,
> 
> On a Meteor Lake laptop with two daisy-chained Thunderbolt 4 monitors,
> the DP tunnel of one display regularly ends up without bandwidth. The
> DRM connector stays "connected" but reports 0 modes (every mode, even
> 640x480, is pruned with CLOCK_HIGH), so the compositor cannot light it
> up. It does not recover on its own, even after the competing
> bandwidth has been released.
> 
> It happens on hotplug and after the displays wake from DPMS off
> (screen lock). Reproduced on a vanilla 7.3.7 kernel with
> thunderbolt.dyndbg=+p drm.debug=0xe; analysis and log excerpt below.
> 
> Booting with thunderbolt.bw_alloc_mode=0 avoids the problem entirely,
> but then the second display is limited to 3840x2160@60 instead of
> @120.

Yes these are in separate BW groups (1 and 2) so the current workaround is
to enable the DP outputs one-by-one. I'm adding Imre to comment on but I
think this is the known "issue".

> Hardware
> --------
> - Host: Dell Precision 5490, BIOS 1.21.1 (04/23/2026)
> - GPU: Meteor Lake-P, Intel Arc Graphics [8086:7d55], i915
>   (display version 14.00, stepping C0)
> - USB4 host: Intel Thunderbolt DMA0/DMA1 [8086:7ec2]/[8086:7ec3],
>   router 8086:7eb2, retimer 8086:0d9c NVM 23.81
> - dGPU: NVIDIA RTX 2000 Ada [10de:28b8], unused (nouveau blacklisted,
>   no proprietary driver loaded); the TB ports are driven by the iGPU
> - Monitors: 2x Lenovo ThinkVision P32UD-40 (3840x2160, 24-120 Hz,
>   VRR), TB4 device vendor 0x108 device 0xa5d1 (Goshen Ridge),
>   NVM 45.c3 on both.
>   Topology: host -> 1-3 (monitor 1) -> 1-303 (monitor 2),
>   USB4 2x 20 Gb/s on both hops.
>   Each monitor also has a USB hub, an RTL8156 NIC and a camera;
>   these keep working when the display fails.
> 
> Software
> --------
> - openSUSE Tumbleweed
> - Reproduced on: 7.3.7-1-vanilla (openSUSE's unpatched kernel-vanilla
>   package), Secure Boot disabled for that test. Tainted: E only
>   (dmi_sysfs: "module verification failed", unrelated).
> - Originally seen on: 7.3.7-1-default and 7.3.6-2-default (openSUSE
>   kernels, not tainted)
> - kernel-firmware-intel 20261120, mtl_dmc.bin v2.23, GuC 70.83.0
> - GNOME 51 / mutter 51.2, Wayland
> - thunderbolt defaults (bw_alloc_mode=Y, clx=Y)
> 
> Steps to reproduce
> ------------------
> 1. Both monitors daisy-chained to one TB4 port, both displays on.
> 2. Either lock the screen and wait for DPMS off, then unlock, or
>    (re)connect the cable between monitor 1 and monitor 2.
> 3. One display stays dark; its connector is "connected" with 0
>    modes; mutter: "Failed to create KMS output: No modes available".
> 
> Frequency: on the openSUSE kernel three times within ~35 minutes of
> normal use, once already ~3 minutes after boot.
> 
> Analysis of the vanilla debug log
> ---------------------------------
> Group 1 = tunnel 0:5 <-> 3:13 (monitor 1, DP-3),
> group 2 = tunnel 0:6 <-> 303:14 (monitor 2, DP-4).
> Log prefixes shortened ("thunderbolt 0000:00:0d.3:" -> "thunderbolt:",
> "i915 0000:00:02.0: [drm:...]" -> "i915:"); full lines are in the
> attached excerpt.
> 
> 1. Monitor 2 is (re)attached. At the same time i915 raises the
>    allocation of monitor 1's tunnel to 21500 Mb/s, although DP-3
>    only needs ~16000 Mb/s (it is set back to 16000 0.4 s later):
> 
>   [797.557660] i915: [DPTUN 1:1:5] Allocating 21500/26000 Mb/s for tunnel: Group alloc:21500/34500 Mb/s (Ok)
>   [797.559334] thunderbolt: 0:5 <-> 3:13 (DP): bandwidth allocation changed to 0/21500 Mb/s
> 
> 2. So monitor 2's request of 18000 Mb/s finds only 13150 Mb/s and
>    is refused:
> 
>   [797.587719] thunderbolt: 0:6: requested bandwidth 18000 Mb/s
>   [797.595662] thunderbolt: 0:6 <-> 303:14 (DP): bandwidth available for allocation 34650/13150 (+ 0 reserved) Mb/s
>   [797.602836] thunderbolt: 0:6 <-> 303:14 (DP): failing the request by rewriting allocated 0/0 Mb/s
>   [797.605016] thunderbolt: 0:6 <-> 303:14 (DP): not enough bandwidth available
>   [797.612712] i915: [DPTUN 1:2:6] Allocating 18000/18500 Mb/s for tunnel: Group alloc:0/18500 Mb/s (Failed, err: -ENOSPC)
>   [797.612801] i915: [DPTUN 1:2:6] BW allocation failed on a connected sink
> 
> 3. i915 then takes the group's available bandwidth as 0 and prunes
>    every mode of DP-4:
> 
>   [797.869668] i915: [DPTUN 1:2:6] Updated group available BW: 18500->0
>   [797.869682] i915: [DPTUN 1:2:6] State update: Changed:yes DPRX:8100x4 Tunnel alloc:0/0 Group alloc:0/0 Mb/s (Ok)
>   [797.870418] i915: [DPTUN 1:2:6] Notify users about BW change: 18500 -> 0
>   [797.896940] drm_mode_prune_invalid: Rejected mode: "640x480": 60 ... (CLOCK_HIGH)
> 
> 4. Monitor 1 goes back to 16000 Mb/s. The CM keeps 5500 Mb/s
>    reserved for group 1 for 10 s, then releases it and raises the
>    estimate for monitor 2's tunnel to 18650 Mb/s, enough for the
>    18000 Mb/s it needs:
> 
>   [797.992094] thunderbolt: group 1 reserved 5500 total 5500 Mb/s
>   [797.994325] thunderbolt: 0:5 <-> 3:13 (DP): bandwidth allocation changed to 0/16000 Mb/s
>   [798.014957] thunderbolt: 0:6 <-> 303:14 (DP): re-calculated estimated bandwidth 13150 (+ 0 reserved) = 13150 Mb/s
>   [808.112815] thunderbolt: group 1 released total 5500 Mb/s
>   [808.133093] thunderbolt: 0:6 <-> 303:14 (DP): re-calculated estimated bandwidth 18650 (+ 0 reserved) = 18650 Mb/s
> 
> 5. But i915 still sees 0 available for group 2 and never retries;
>    DP-4 stays at 0 modes until reboot or monitor power cycle:
> 
>   [808.160825] i915: [DPTUN 1:2:6] State update: Changed:no DPRX:8100x4 Tunnel alloc:0/0 Group alloc:0/0 Mb/s (Ok)
> 
> So there seem to be two problems:
>  a) A transient over-allocation for one tunnel (21500 vs. 16000
>     Mb/s) during a modeset makes a concurrent allocation for the
>     other tunnel in the same USB4 link fail.
>  b) After such a failure the tunnel/group is stuck at 0 available
>     bandwidth on the i915 side, even though the CM later reports an
>     estimate of 18650 Mb/s for it. Expected: i915 notices the new
>     estimate (or the CM notifies it) and the connector's modes come
>     back.
> 
> On the openSUSE kernel the same situation additionally showed the
> DPTX request timing out, which I did not see in the vanilla run:
> 
>   thunderbolt 0000:00:0d.3: 0:6 <-> 303:14 (DP): not enough bandwidth available
>   thunderbolt 0000:00:0d.3: 0:6: timeout waiting for DPTX request to clear
>   thunderbolt 0000:00:0d.3: 0:6: timeout waiting for DPTX request to clear
>   thunderbolt 0000:00:0d.3: 0:6 <-> 303:14 (DP): failed to change bandwidth allocation
> 
> The failure always hits the tunnel that is set up last, not a
> particular monitor: after power-cycling monitor 2 on the openSUSE
> kernel, the same failure moved to monitor 1's tunnel (0:5 <-> 3:13).
> 
> Further observations (possibly separate issues)
> -----------------------------------------------
> - On the vanilla kernel the link between monitor 1 and monitor 2
>   (3:3) never came up at boot ("3:3: is unplugged (state: 7)"),
>   even after power-cycling monitor 2. Only replugging the cable
>   between the monitors helped. On the openSUSE kernel 1-303 was
>   always found at boot.
> - After replugging, the inter-monitor link dropped twice within
>   ~1.5 s of enumeration before it stayed up, once with the USB3/PCIe
>   tunnels failing to activate:
> 
>   [790.070360] thunderbolt 0000:00:0d.3: acking hot unplug event on 3:3
>   [791.491848] thunderbolt 0000:00:0d.3: 3:17 <-> 303:16 (USB3): activation failed
>   [791.498778] thunderbolt 0000:00:0d.3: 303:9: PCIe tunnel activation failed, aborting
>   [791.498807] thunderbolt 0000:00:0d.3: 3:3: switch unplugged
> 
>   The same "failed to enable TMU" / "USB3 Down path activation
>   failed: -107" sequence appears on the openSUSE kernel after
>   power-cycling monitor 2.
> - While unplugging the host cable on the openSUSE kernel there were
>   two WARNINGs in typec/UCSI (typec_altmode_update_active:
>   "!try_module_get(adev->dev.driver->owner)" at
>   drivers/usb/typec/class.c:311, and module_put "ret < 0" via
>   typec_remove <- ucsi_unregister_partner). Included in
>   dmesg-voll.txt.xz; I can report them separately.
> 
> Attachments
> -----------
> - dmesg-vanilla-2.txt.xz           full dmesg, 7.3.7-1-vanilla,
>                                    thunderbolt.dyndbg=+p
>                                    drm.debug=0xe; failure at ~797 s
> - dmesg-vanilla-2-excerpt.txt      relevant lines 796-808 s
> - dmesg-voll.txt.xz                full dmesg, 7.3.7-1-default,
>                                    failures with DPTX timeout,
>                                    typec WARNs
> - dmesg-volltb_tb_bw_disabled.txt.xz
>                                    full dmesg, 7.3.7-1-default,
>                                    thunderbolt.bw_alloc_mode=0
> - lspci-vnn.txt
> 
> I don't know of a kernel version where this worked, so I cannot say
> whether it is a regression. I'm happy to test patches or collect
> more data.
> 
> Thanks,
> Mark Trompell




> 0000:00:00.0 Host bridge [0600]: Intel Corporation Meteor Lake-H 6p+8e cores Host Bridge/DRAM Controller [8086:7d01] (rev 04)
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: bus master, fast devsel, latency 0, IOMMU group 1
> 	Capabilities: <access denied>
> 	Kernel driver in use: igen6_edac
> 	Kernel modules: igen6_edac
> 
> 0000:00:01.0 PCI bridge [0604]: Intel Corporation Core Ultra 200 Series Processors PCIe Root Port #12 [8086:7ecc] (rev 10) (prog-if 00 [Normal decode])
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: bus master, fast devsel, latency 0, IRQ 122, IOMMU group 2
> 	Bus: primary=00, secondary=01, subordinate=01, sec-latency=0
> 	I/O behind bridge: 3000-3fff [size=4K] [16-bit]
> 	Memory behind bridge: 89000000-89ffffff [size=16M] [32-bit]
> 	Prefetchable memory behind bridge: 4000000000-4201ffffff [size=8224M] [32-bit]
> 	Capabilities: <access denied>
> 	Kernel driver in use: pcieport
> 	Kernel modules: shpchp
> 
> 0000:00:02.0 VGA compatible controller [0300]: Intel Corporation Meteor Lake-P [Intel Arc Graphics] [8086:7d55] (rev 08) (prog-if 00 [VGA controller])
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: bus master, fast devsel, latency 0, IRQ 129, IOMMU group 0
> 	Memory at 622a000000 (64-bit, prefetchable) [size=16M]
> 	Memory at 4210000000 (64-bit, prefetchable) [size=256M]
> 	Expansion ROM at 000c0000 [virtual] [disabled] [size=128K]
> 	Capabilities: <access denied>
> 	Kernel driver in use: i915
> 	Kernel modules: i915, xe
> 
> 0000:00:04.0 Signal processing controller [1180]: Intel Corporation Core Ultra 200H/200V Series Processors Dynamic Tuning Technology (DTT) [8086:7d03] (rev 04)
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: bus master, fast devsel, latency 0, IRQ 16, IOMMU group 3
> 	Memory at 622d2c0000 (64-bit, non-prefetchable) [size=128K]
> 	Capabilities: <access denied>
> 	Kernel driver in use: proc_thermal_pci
> 	Kernel modules: processor_thermal_device_pci
> 
> 0000:00:05.0 Multimedia controller [0480]: Intel Corporation Core Ultra 200H/200V Series Processors IPU [8086:7d19] (rev 04)
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: bus master, fast devsel, latency 0, IRQ 16, IOMMU group 4
> 	Memory at 622c000000 (64-bit, non-prefetchable) [size=16M]
> 	Capabilities: <access denied>
> 	Kernel driver in use: intel-ipu6
> 	Kernel modules: intel_ipu6
> 
> 0000:00:06.0 PCI bridge [0604]: Intel Corporation Meteor Lake-H/U PCIe Root Port #9 [8086:7e4d] (rev 20) (prog-if 00 [Normal decode])
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: bus master, fast devsel, latency 0, IRQ 123, IOMMU group 5
> 	Bus: primary=00, secondary=02, subordinate=02, sec-latency=0
> 	I/O behind bridge: [disabled] [16-bit]
> 	Memory behind bridge: 8a100000-8a1fffff [size=1M] [32-bit]
> 	Prefetchable memory behind bridge: [disabled] [64-bit]
> 	Capabilities: <access denied>
> 	Kernel driver in use: pcieport
> 	Kernel modules: shpchp
> 
> 0000:00:07.0 PCI bridge [0604]: Intel Corporation Core Ultra 200 Series Processors USB Type-C Subsystem PCIe Root Port #16 [8086:7ec4] (rev 10) (prog-if 00 [Normal decode])
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: bus master, fast devsel, latency 0, IRQ 124, IOMMU group 6
> 	Bus: primary=00, secondary=03, subordinate=2c, sec-latency=0
> 	I/O behind bridge: f000-ffff [size=4K] [16-bit]
> 	Memory behind bridge: 82000000-87ffffff [size=96M] [32-bit]
> 	Prefetchable memory behind bridge: 4220000000-4a1fffffff [size=32G] [32-bit]
> 	Capabilities: <access denied>
> 	Kernel driver in use: pcieport
> 	Kernel modules: shpchp
> 
> 0000:00:07.1 PCI bridge [0604]: Intel Corporation Core Ultra 200 Series Processors USB Type-C Subsystem PCIe Root Port #17 [8086:7ec5] (rev 10) (prog-if 00 [Normal decode])
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: bus master, fast devsel, latency 0, IRQ 125, IOMMU group 7
> 	Bus: primary=00, secondary=2d, subordinate=56, sec-latency=0
> 	I/O behind bridge: d000-dfff [size=4K] [16-bit]
> 	Memory behind bridge: 7c000000-81ffffff [size=96M] [32-bit]
> 	Prefetchable memory behind bridge: 4a20000000-521fffffff [size=32G] [32-bit]
> 	Capabilities: <access denied>
> 	Kernel driver in use: pcieport
> 	Kernel modules: shpchp
> 
> 0000:00:07.2 PCI bridge [0604]: Intel Corporation Core Ultra 200 Series Processors USB Type-C Subsystem PCIe Root Port #18 [8086:7ec6] (rev 10) (prog-if 00 [Normal decode])
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: bus master, fast devsel, latency 0, IRQ 126, IOMMU group 8
> 	Bus: primary=00, secondary=57, subordinate=80, sec-latency=0
> 	I/O behind bridge: c000-cfff [size=4K] [16-bit]
> 	Memory behind bridge: 76000000-7bffffff [size=96M] [32-bit]
> 	Prefetchable memory behind bridge: 5220000000-5a1fffffff [size=32G] [32-bit]
> 	Capabilities: <access denied>
> 	Kernel driver in use: pcieport
> 	Kernel modules: shpchp
> 
> 0000:00:07.3 PCI bridge [0604]: Intel Corporation Core Ultra 200 Series Processors USB Type-C Subsystem PCIe Root Port #19 [8086:7ec7] (rev 10) (prog-if 00 [Normal decode])
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: bus master, fast devsel, latency 0, IRQ 127, IOMMU group 9
> 	Bus: primary=00, secondary=81, subordinate=aa, sec-latency=0
> 	I/O behind bridge: [disabled] [16-bit]
> 	Memory behind bridge: 70000000-75ffffff [size=96M] [32-bit]
> 	Prefetchable memory behind bridge: 5a20000000-621fffffff [size=32G] [32-bit]
> 	Capabilities: <access denied>
> 	Kernel driver in use: pcieport
> 	Kernel modules: shpchp
> 
> 0000:00:08.0 System peripheral [0880]: Intel Corporation Meteor Lake-P Gaussian & Neural-Network Accelerator [8086:7e4c] (rev 20)
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: fast devsel, IRQ 255, IOMMU group 10
> 	Memory at 622d320000 (64-bit, non-prefetchable) [disabled] [size=4K]
> 	Capabilities: <access denied>
> 
> 0000:00:0a.0 Signal processing controller [1180]: Intel Corporation Core Ultra 200H/200V Series Processors Platform Monitoring Technology (PMT) [8086:7d0d] (rev 01)
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: fast devsel, IOMMU group 11
> 	Memory at 622d280000 (64-bit, non-prefetchable) [size=256K]
> 	Capabilities: <access denied>
> 	Kernel driver in use: intel_vsec
> 	Kernel modules: intel_vsec
> 
> 0000:00:0b.0 Processing accelerators [1200]: Intel Corporation Core Ultra 200H/200V Series Processors NPU [8086:7d1d] (rev 04)
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: bus master, fast devsel, latency 0, IRQ 189, IOMMU group 12
> 	Memory at 6220000000 (64-bit, non-prefetchable) [size=128M]
> 	Memory at 622d31f000 (64-bit, non-prefetchable) [size=4K]
> 	Capabilities: <access denied>
> 	Kernel driver in use: intel_vpu
> 	Kernel modules: intel_vpu
> 
> 0000:00:0d.0 USB controller [0c03]: Intel Corporation Core Ultra 200 Series Processors USB xHCI [8086:7ec0] (rev 10) (prog-if 30 [XHCI])
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: bus master, medium devsel, latency 0, IRQ 191, IOMMU group 13
> 	Memory at 622d300000 (64-bit, non-prefetchable) [size=64K]
> 	Capabilities: <access denied>
> 	Kernel driver in use: xhci_hcd
> 	Kernel modules: xhci_pci
> 
> 0000:00:0d.2 USB controller [0c03]: Intel Corporation Core Ultra 200 Series Processors Thunderbolt DMA0 [8086:7ec2] (rev 10) (prog-if 40 [USB4 Host Interface])
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: bus master, fast devsel, latency 0, IRQ 16, IOMMU group 13
> 	Memory at 622d240000 (64-bit, non-prefetchable) [size=256K]
> 	Memory at 622d31e000 (64-bit, non-prefetchable) [size=4K]
> 	Capabilities: <access denied>
> 	Kernel driver in use: thunderbolt
> 	Kernel modules: thunderbolt
> 
> 0000:00:0d.3 USB controller [0c03]: Intel Corporation Core Ultra 200 Series Processors Thunderbolt DMA1 [8086:7ec3] (rev 10) (prog-if 40 [USB4 Host Interface])
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: bus master, fast devsel, latency 0, IRQ 16, IOMMU group 13
> 	Memory at 622d200000 (64-bit, non-prefetchable) [size=256K]
> 	Memory at 622d31d000 (64-bit, non-prefetchable) [size=4K]
> 	Capabilities: <access denied>
> 	Kernel driver in use: thunderbolt
> 	Kernel modules: thunderbolt
> 
> 0000:00:0e.0 RAID bus controller [0104]: Intel Corporation Core Ultra 200H/200V Series Processors VMD [8086:7d0b] (prog-if 00 [Vendor specific])
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: bus master, fast devsel, latency 0, IOMMU group 14
> 	Memory at 6228000000 (64-bit, non-prefetchable) [size=32M]
> 	Memory at 88000000 (32-bit, non-prefetchable) [size=16M]
> 	Memory at 622b000000 (64-bit, non-prefetchable) [size=16M]
> 	Capabilities: <access denied>
> 	Kernel driver in use: vmd
> 	Kernel modules: vmd, ahci
> 
> 0000:00:12.0 Serial controller [0700]: Intel Corporation Meteor Lake-P Integrated Sensor Hub [8086:7e45] (rev 20) (prog-if 00 [8250])
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: bus master, fast devsel, latency 0, IRQ 190, IOMMU group 15
> 	Memory at 622d2f0000 (64-bit, non-prefetchable) [size=64K]
> 	Capabilities: <access denied>
> 	Kernel driver in use: intel_ish_ipc
> 	Kernel modules: intel_ish_ipc
> 
> 0000:00:14.0 USB controller [0c03]: Intel Corporation Meteor Lake-P USB 3.2 Gen 2x1 xHCI Host Controller [8086:7e7d] (rev 20) (prog-if 30 [XHCI])
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: bus master, medium devsel, latency 0, IRQ 199, IOMMU group 16
> 	Memory at 622d2e0000 (64-bit, non-prefetchable) [size=64K]
> 	Capabilities: <access denied>
> 	Kernel driver in use: xhci_hcd
> 	Kernel modules: xhci_pci
> 
> 0000:00:14.2 RAM memory [0500]: Intel Corporation Meteor Lake-H/U Shared SRAM [8086:7e7f] (rev 20)
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: fast devsel, IOMMU group 16
> 	Memory at 622d314000 (64-bit, non-prefetchable) [size=16K]
> 	Memory at 622d31c000 (64-bit, non-prefetchable) [size=4K]
> 	Capabilities: <access denied>
> 	Kernel driver in use: intel_pmc_ssram_telemetry
> 	Kernel modules: intel_pmc_ssram_telemetry
> 
> 0000:00:15.0 Serial bus controller [0c80]: Intel Corporation Meteor Lake-P Serial IO I2C Controller #0 [8086:7e78] (rev 20)
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: bus master, fast devsel, latency 0, IRQ 32, IOMMU group 17
> 	Memory at 4209000000 (64-bit, non-prefetchable) [size=4K]
> 	Capabilities: <access denied>
> 	Kernel driver in use: intel-lpss
> 	Kernel modules: intel_lpss_pci
> 
> 0000:00:15.3 Serial bus controller [0c80]: Intel Corporation Meteor Lake-P Serial IO I2C Controller #3 [8086:7e7b] (rev 20)
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: bus master, fast devsel, latency 0, IRQ 35, IOMMU group 17
> 	Memory at 4209001000 (64-bit, non-prefetchable) [size=4K]
> 	Capabilities: <access denied>
> 	Kernel driver in use: intel-lpss
> 	Kernel modules: intel_lpss_pci
> 
> 0000:00:16.0 Communication controller [0780]: Intel Corporation Meteor Lake-P CSME HECI #1 [8086:7e70] (rev 20)
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: bus master, fast devsel, latency 0, IRQ 226, IOMMU group 18
> 	Memory at 622d319000 (64-bit, non-prefetchable) [size=4K]
> 	Capabilities: <access denied>
> 	Kernel driver in use: mei_me
> 	Kernel modules: mei_me
> 
> 0000:00:16.3 Serial controller [0700]: Intel Corporation Meteor Lake-P Keyboard and Text (KT) Redirection [8086:7e73] (rev 20) (prog-if 02 [16550])
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: 66MHz, fast devsel, IRQ 19, IOMMU group 18
> 	I/O ports at 4020 [size=8]
> 	Memory at 8a281000 (32-bit, non-prefetchable) [size=4K]
> 	Capabilities: <access denied>
> 	Kernel driver in use: serial
> 	Kernel modules: 8250_pci
> 
> 0000:00:1c.0 PCI bridge [0604]: Intel Corporation Meteor Lake-H/U PCIe Root Port #8 [8086:7e3f] (rev 20) (prog-if 00 [Normal decode])
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: bus master, fast devsel, latency 0, IRQ 128, IOMMU group 19
> 	Bus: primary=00, secondary=ab, subordinate=ab, sec-latency=0
> 	I/O behind bridge: [disabled] [16-bit]
> 	Memory behind bridge: 8a000000-8a0fffff [size=1M] [32-bit]
> 	Prefetchable memory behind bridge: [disabled] [64-bit]
> 	Capabilities: <access denied>
> 	Kernel driver in use: pcieport
> 	Kernel modules: shpchp
> 
> 0000:00:1f.0 ISA bridge [0601]: Intel Corporation Meteor Lake-H eSPI Controller [8086:7e02] (rev 20)
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: bus master, fast devsel, latency 0, IOMMU group 20
> 
> 0000:00:1f.3 Multimedia audio controller [0401]: Intel Corporation Meteor Lake-P HD Audio Controller [8086:7e28] (rev 20)
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: bus master, fast devsel, latency 64, IRQ 256, IOMMU group 20
> 	Memory at 622d310000 (64-bit, non-prefetchable) [size=16K]
> 	Memory at 622d000000 (64-bit, non-prefetchable) [size=2M]
> 	Capabilities: <access denied>
> 	Kernel driver in use: sof-audio-pci-intel-mtl
> 	Kernel modules: snd_sof_pci_intel_mtl, snd_hda_intel
> 
> 0000:00:1f.4 SMBus [0c05]: Intel Corporation Meteor Lake-P SMBus Controller [8086:7e22] (rev 20)
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: medium devsel, IRQ 18, IOMMU group 20
> 	Memory at 622d318000 (64-bit, non-prefetchable) [size=256]
> 	I/O ports at efa0 [size=32]
> 	Kernel driver in use: i801_smbus
> 	Kernel modules: i2c_i801
> 
> 0000:00:1f.5 Serial bus controller [0c80]: Intel Corporation Meteor Lake-P SPI Controller [8086:7e23] (rev 20)
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: fast devsel, IOMMU group 20
> 	Memory at 8a200000 (32-bit, non-prefetchable) [size=4K]
> 	Kernel driver in use: intel-spi
> 	Kernel modules: spi_intel_pci
> 
> 0000:01:00.0 3D controller [0302]: NVIDIA Corporation AD107GLM [RTX 2000 Ada Generation Laptop GPU] [10de:28b8] (rev a1)
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: bus master, fast devsel, latency 0, IRQ 255, IOMMU group 21
> 	Memory at 89000000 (32-bit, non-prefetchable) [size=16M]
> 	Memory at 4000000000 (64-bit, prefetchable) [size=8G]
> 	Memory at 4200000000 (64-bit, prefetchable) [size=32M]
> 	I/O ports at 3000 [size=128]
> 	Expansion ROM at <ignored> [disabled]
> 	Capabilities: <access denied>
> 	Kernel modules: nouveau, nvidia_drm, nvidia
> 
> 0000:02:00.0 Network controller [0280]: Intel Corporation Wi-Fi 7(802.11be) AX1775*/AX1790*/BE20*/BE401/BE1750* 2x2 [8086:272b] (rev 1a)
> 	Subsystem: Intel Corporation BE200 320MHz [Gale Peak] [8086:40f0]
> 	Flags: bus master, fast devsel, latency 0, IRQ 16, IOMMU group 22
> 	Memory at 8a100000 (64-bit, non-prefetchable) [size=16K]
> 	Capabilities: <access denied>
> 	Kernel driver in use: iwlwifi
> 	Kernel modules: iwlwifi
> 
> 0000:81:00.0 PCI bridge [0604]: Intel Corporation Thunderbolt 4 Bridge [Goshen Ridge 2020] [8086:0b26] (rev 03) (prog-if 00 [Normal decode])
> 	Subsystem: Intel Corporation Device [8086:0000]
> 	Physical Slot: 15
> 	Flags: bus master, fast devsel, latency 0, IRQ 16, IOMMU group 23
> 	Bus: primary=81, secondary=82, subordinate=aa, sec-latency=0
> 	I/O behind bridge: [disabled] [32-bit]
> 	Memory behind bridge: 70000000-75ffffff [size=96M] [32-bit]
> 	Prefetchable memory behind bridge: 5a20000000-621fffffff [size=32G] [32-bit]
> 	Capabilities: <access denied>
> 	Kernel driver in use: pcieport
> 	Kernel modules: shpchp
> 
> 0000:82:00.0 PCI bridge [0604]: Intel Corporation Thunderbolt 4 Bridge [Goshen Ridge 2020] [8086:0b26] (rev 03) (prog-if 00 [Normal decode])
> 	Subsystem: Intel Corporation Device [8086:0000]
> 	Flags: fast devsel, IRQ 16, IOMMU group 24
> 	Bus: primary=82, secondary=83, subordinate=83, sec-latency=0
> 	I/O behind bridge: [disabled] [32-bit]
> 	Memory behind bridge: [disabled] [32-bit]
> 	Prefetchable memory behind bridge: [disabled] [64-bit]
> 	Capabilities: <access denied>
> 	Kernel driver in use: pcieport
> 	Kernel modules: shpchp
> 
> 0000:82:01.0 PCI bridge [0604]: Intel Corporation Thunderbolt 4 Bridge [Goshen Ridge 2020] [8086:0b26] (rev 03) (prog-if 00 [Normal decode])
> 	Subsystem: Intel Corporation Device [8086:0000]
> 	Flags: bus master, fast devsel, latency 0, IRQ 248, IOMMU group 25
> 	Bus: primary=82, secondary=84, subordinate=90, sec-latency=0
> 	I/O behind bridge: [disabled] [32-bit]
> 	Memory behind bridge: 70000000-71efffff [size=31M] [32-bit]
> 	Prefetchable memory behind bridge: 5a20000000-5cca9fffff [size=10922M] [32-bit]
> 	Capabilities: <access denied>
> 	Kernel driver in use: pcieport
> 	Kernel modules: shpchp
> 
> 0000:82:02.0 PCI bridge [0604]: Intel Corporation Thunderbolt 4 Bridge [Goshen Ridge 2020] [8086:0b26] (rev 03) (prog-if 00 [Normal decode])
> 	Subsystem: Intel Corporation Device [8086:0000]
> 	Flags: bus master, fast devsel, latency 0, IRQ 249, IOMMU group 26
> 	Bus: primary=82, secondary=91, subordinate=9d, sec-latency=0
> 	I/O behind bridge: [disabled] [32-bit]
> 	Memory behind bridge: 71f00000-73dfffff [size=31M] [32-bit]
> 	Prefetchable memory behind bridge: 5ccaa00000-5f753fffff [size=10922M] [32-bit]
> 	Capabilities: <access denied>
> 	Kernel driver in use: pcieport
> 	Kernel modules: shpchp
> 
> 0000:82:03.0 PCI bridge [0604]: Intel Corporation Thunderbolt 4 Bridge [Goshen Ridge 2020] [8086:0b26] (rev 03) (prog-if 00 [Normal decode])
> 	Subsystem: Intel Corporation Device [8086:0000]
> 	Flags: bus master, fast devsel, latency 0, IRQ 250, IOMMU group 27
> 	Bus: primary=82, secondary=9e, subordinate=a9, sec-latency=0
> 	I/O behind bridge: [disabled] [32-bit]
> 	Memory behind bridge: 73e00000-75cfffff [size=31M] [32-bit]
> 	Prefetchable memory behind bridge: 5f75400000-621fdfffff [size=10922M] [32-bit]
> 	Capabilities: <access denied>
> 	Kernel driver in use: pcieport
> 	Kernel modules: shpchp
> 
> 0000:82:04.0 PCI bridge [0604]: Intel Corporation Thunderbolt 4 Bridge [Goshen Ridge 2020] [8086:0b26] (rev 03) (prog-if 00 [Normal decode])
> 	Subsystem: Intel Corporation Device [8086:0000]
> 	Flags: bus master, fast devsel, latency 0, IRQ 251, IOMMU group 28
> 	Bus: primary=82, secondary=aa, subordinate=aa, sec-latency=0
> 	I/O behind bridge: [disabled] [32-bit]
> 	Memory behind bridge: [disabled] [32-bit]
> 	Prefetchable memory behind bridge: [disabled] [64-bit]
> 	Capabilities: <access denied>
> 	Kernel driver in use: pcieport
> 	Kernel modules: shpchp
> 
> 0000:84:00.0 PCI bridge [0604]: Intel Corporation Thunderbolt 4 Bridge [Goshen Ridge 2020] [8086:0b26] (rev 03) (prog-if 00 [Normal decode])
> 	Subsystem: Intel Corporation Device [8086:0000]
> 	Physical Slot: 1
> 	Flags: bus master, fast devsel, latency 0, IRQ 17, IOMMU group 29
> 	Bus: primary=84, secondary=85, subordinate=90, sec-latency=0
> 	I/O behind bridge: [disabled] [32-bit]
> 	Memory behind bridge: 70000000-71efffff [size=31M] [32-bit]
> 	Prefetchable memory behind bridge: 5a20000000-5cca9fffff [size=10922M] [32-bit]
> 	Capabilities: <access denied>
> 	Kernel driver in use: pcieport
> 	Kernel modules: shpchp
> 
> 0000:85:00.0 PCI bridge [0604]: Intel Corporation Thunderbolt 4 Bridge [Goshen Ridge 2020] [8086:0b26] (rev 03) (prog-if 00 [Normal decode])
> 	Subsystem: Intel Corporation Device [8086:0000]
> 	Flags: fast devsel, IRQ 17, IOMMU group 30
> 	Bus: primary=85, secondary=86, subordinate=86, sec-latency=0
> 	I/O behind bridge: [disabled] [32-bit]
> 	Memory behind bridge: [disabled] [32-bit]
> 	Prefetchable memory behind bridge: [disabled] [64-bit]
> 	Capabilities: <access denied>
> 	Kernel driver in use: pcieport
> 	Kernel modules: shpchp
> 
> 0000:85:01.0 PCI bridge [0604]: Intel Corporation Thunderbolt 4 Bridge [Goshen Ridge 2020] [8086:0b26] (rev 03) (prog-if 00 [Normal decode])
> 	Subsystem: Intel Corporation Device [8086:0000]
> 	Flags: bus master, fast devsel, latency 0, IRQ 252, IOMMU group 31
> 	Bus: primary=85, secondary=87, subordinate=89, sec-latency=0
> 	I/O behind bridge: [disabled] [32-bit]
> 	Memory behind bridge: 70000000-708fffff [size=9M] [32-bit]
> 	Prefetchable memory behind bridge: 5a20000000-5b037fffff [size=3640M] [32-bit]
> 	Capabilities: <access denied>
> 	Kernel driver in use: pcieport
> 	Kernel modules: shpchp
> 
> 0000:85:02.0 PCI bridge [0604]: Intel Corporation Thunderbolt 4 Bridge [Goshen Ridge 2020] [8086:0b26] (rev 03) (prog-if 00 [Normal decode])
> 	Subsystem: Intel Corporation Device [8086:0000]
> 	Flags: bus master, fast devsel, latency 0, IRQ 253, IOMMU group 32
> 	Bus: primary=85, secondary=8a, subordinate=8c, sec-latency=0
> 	I/O behind bridge: [disabled] [32-bit]
> 	Memory behind bridge: 70900000-711fffff [size=9M] [32-bit]
> 	Prefetchable memory behind bridge: 5b03800000-5be6ffffff [size=3640M] [32-bit]
> 	Capabilities: <access denied>
> 	Kernel driver in use: pcieport
> 	Kernel modules: shpchp
> 
> 0000:85:03.0 PCI bridge [0604]: Intel Corporation Thunderbolt 4 Bridge [Goshen Ridge 2020] [8086:0b26] (rev 03) (prog-if 00 [Normal decode])
> 	Subsystem: Intel Corporation Device [8086:0000]
> 	Flags: bus master, fast devsel, latency 0, IRQ 254, IOMMU group 33
> 	Bus: primary=85, secondary=8d, subordinate=8f, sec-latency=0
> 	I/O behind bridge: [disabled] [32-bit]
> 	Memory behind bridge: 71200000-71afffff [size=9M] [32-bit]
> 	Prefetchable memory behind bridge: 5be7000000-5cca7fffff [size=3640M] [32-bit]
> 	Capabilities: <access denied>
> 	Kernel driver in use: pcieport
> 	Kernel modules: shpchp
> 
> 0000:85:04.0 PCI bridge [0604]: Intel Corporation Thunderbolt 4 Bridge [Goshen Ridge 2020] [8086:0b26] (rev 03) (prog-if 00 [Normal decode])
> 	Subsystem: Intel Corporation Device [8086:0000]
> 	Flags: bus master, fast devsel, latency 0, IRQ 255, IOMMU group 34
> 	Bus: primary=85, secondary=90, subordinate=90, sec-latency=0
> 	I/O behind bridge: [disabled] [32-bit]
> 	Memory behind bridge: [disabled] [32-bit]
> 	Prefetchable memory behind bridge: [disabled] [64-bit]
> 	Capabilities: <access denied>
> 	Kernel driver in use: pcieport
> 	Kernel modules: shpchp
> 
> 0000:ab:00.0 Unassigned class [ff00]: Realtek Semiconductor Co., Ltd. RTS5260 PCI Express Card Reader [10ec:5260] (rev 01)
> 	Subsystem: Dell Device [1028:0cc7]
> 	Flags: bus master, fast devsel, latency 0, IRQ 188, IOMMU group 35
> 	Memory at 8a000000 (32-bit, non-prefetchable) [size=4K]
> 	Capabilities: <access denied>
> 	Kernel driver in use: rtsx_pci
> 	Kernel modules: rtsx_pci
> 
> 10000:e0:06.0 System peripheral [0880]: Intel Corporation RST VMD Managed Controller [8086:09ab]
> 	Flags: fast devsel, IOMMU group 14
> 
> 10000:e0:06.1 PCI bridge [0604]: Intel Corporation Core Ultra 200 Series Processors PCIe Root Port #10 [8086:7eca] (rev 10) (prog-if 00 [Normal decode])
> 	Flags: bus master, fast devsel, latency 0, IRQ 132, IOMMU group 14
> 	Bus: primary=00, secondary=e1, subordinate=e1, sec-latency=0
> 	I/O behind bridge: [disabled] [16-bit]
> 	Memory behind bridge: 88000000-880fffff [size=1M] [32-bit]
> 	Prefetchable memory behind bridge: [disabled] [64-bit]
> 	Capabilities: <access denied>
> 	Kernel driver in use: pcieport
> 	Kernel modules: shpchp
> 
> 10000:e1:00.0 Non-Volatile memory controller [0108]: Micron Technology Inc 3500 NVMe SSD [1344:5415] (rev 01) (prog-if 02 [NVM Express])
> 	Subsystem: Micron Technology Inc Device [1344:2b00]
> 	Flags: bus master, fast devsel, latency 0, IOMMU group 14
> 	Memory at 88000000 (64-bit, non-prefetchable) [size=16K]
> 	Capabilities: <access denied>
> 	Kernel driver in use: nvme
> 	Kernel modules: nvme
> 

