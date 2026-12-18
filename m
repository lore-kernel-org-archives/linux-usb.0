Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574465;
	b=BbmwySGV3RKLSoCU0/S6ccETLd3ctUYChlGlkmZq4tCBQKEyMzNcava3LCZoCzxGTrMG
	 ZVM9uK0HemBab1wE+TiBBlt4rvHkXFAqio1gC6+M6xWJtI8yqeeAzX2Z8Dvfl91VLzthW
	 dszxbdrsr1CceiHsdm7vMlTeW6NisGPq/qb89KFZDzZSsdlDlaLqM4ze/ZHFjI3BKvKL7
	 0nscpUkTjmfCrkuQGFF6OpWm2nHunAT4hYlLXgsl3OEykUl79pc0f1ADC+8tHFf6mBzkF
	 L9OAVqQniqkN2GY+Epu6A60f7G5hMtHUNA1Wpygp0cLiWSISzdcvAWZg3KdKtd8m1Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574465;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-MTK;
	bh=hvApROYnFLxBaG/9GnaYJWZw39nqlOCOEiYrQOnAU+0=;
	b=t/hFXv89/U4ivWtcQqI88CBsZaOjeKwMtBB/D9DxtHqjGjPALRdfx1I1bWa2YGyrFQhq
	 HAhMMyT9wcs/YTr0z2InYLZuJxzWok3NdmUA10VcoJK/HL3C8+e36f3by7tTvm7S5fw4u
	 SWJxRQPQSWwgq1kVm1ZVuf5e0AHrg4eJbFYlTlSFueul1KNUNca6oRjIXhB/h39r3WXBp
	 hLa6jORjCNo1eynk0eI4Kx2b4lK1kJiBRYkg+4aov2uyfegYi4UzFkUt/EmICCDql9oIz
	 WaN2bxXj2vt2YPjTEtTU3wbZUqM6VestV6w09ssnxMg8Zocv44QOYEnyby3aXI0inZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=gCKK6m6m;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D88606A32E;
	Fri, 18 Dec 2026 06:14:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3D88606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=gCKK6m6m
X-UUID: 42121846faaa11f1a7aecdb2598be72c-20261218
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=hvApROYnFLxBaG/9GnaYJWZw39nqlOCOEiYrQOnAU+0=;
	b=gCKK6m6m041Dw/srcKHOJvzM/K+3kLo4jr6iD7TCbo54x2C97VH41ptROveGZbWe5r1xDgoY+HkQ6eAWZ+yGpct8qMIPeW/7xJYu2/wOJP7oqWdRYGiaKA+QFmnRoQHVYFK0dSCZw5L0HAMSGIFMJGn/BszpExelZdmArjJW3kY=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:faca52c8-c1e2-479f-bf97-2d2579670080,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:20742a74-2229-4bc4-b823-906f261a24de,B
	ulkID:nil,BulkQuantity:0,SF:102|160|836|865|888|898,TC:-5,Content:0|15|50|
	99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 42121846faaa11f1a7aecdb2598be72c-20261218
Received: from mtkmbs11n2.mediatek.inc [(172.21.101.187)] by mailgw02.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 867731578; Fri, 18 Dec 2026 14:14:18 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 14:14:17 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 18 Dec 2026 14:14:16 +0800
From: Chunfeng Yun <chunfeng.yun@mediatek.com>
To: Mika Westerberg <westeri@kernel.org>
CC: Andreas Noever <andreas.noever@gmail.com>, Konrad Dybcio
	<konrad.dybcio@oss.qualcomm.com>, Sven Peter <sven@kernel.org>, Yehezkel
 Bernat <YehezkelShB@gmail.com>, Matthias Brugger <matthias.bgg@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, <linux-kernel@vger.kernel.org>,
	<linux-usb@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-mediatek@lists.infradead.org>, Chunfeng Yun
	<chunfeng.yun@mediatek.com>
Subject: [PATCH v5 00/11] thunderbolt: Add platform NHI driver and modularize PCIe NHI
Date: Fri, 18 Dec 2026 14:13:36 +0800
Message-ID: <20261218061406.2269472-1-chunfeng.yun@mediatek.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N

Historically, the USB4 / Thunderbolt subsystem has had a hard dependency
on PCI, bundling the core framework, the PCIe-attached Native Host
Interface (NHI) driver (pci.c), and the Intel Connection Manager (icm.c)
into a single module (thunderbolt.ko).

Modern ARM64 SoCs (such as MediaTek MT8901 / MT8992) integrate the USB4
host router and NHI directly as a memory-mapped platform device described
via ACPI ("ACPI0015"). Furthermore, embedded and SoC-based platforms
often lack PCIe-attached host routers and do not require Intel ICM
support, making a mandatory PCI dependency and bundled PCIe code
undesirable.

This series:
1. Refactors and encapsulates internal subsystem interfaces (interrupt
   handling, router device type checks, bus walks, and teardown).
2. Decouples PCIe NHI and Intel ICM support from the core framework into
   an opt-in module (thunderbolt_pci.ko).
3. Makes struct tb_nhi_ops optional for simple drivers.
4. Switches non-MSI-X interrupts to a threaded IRQ to support
   level-triggered interrupts without interrupt storms.
5. Introduces a standalone platform NHI driver (thunderbolt_platform.ko).

Overview of Changes
===================

1. Subsystem Interface Encapsulation (Patches 1-7)
   In preparation for modularizing PCIe NHI support, several internal
   abstractions are cleaned up to avoid leaking core internals across
   module boundaries:
   - Patch 1 renames core ring and NHI symbols to use standard tb_/tb_ring_
     prefixes.
   - Patch 2 internalizes non-MSI-X interrupt request and work handling
     into nhi.c, allowing nhi_isr(), nhi_interrupt_work(), and
     nhi_disable_interrupts() to become static, and drops the
     .init_interrupts callback from struct tb_nhi_ops.
   - Patch 3 encapsulates router device type checking within switch.c by
     moving tb_is_switch() and tb_to_switch() out-of-line, making
     tb_switch_type static to switch.c, and introducing
     tb_switch_has_children(), which also accounts for connected XDomains
     to avoid prematurely powering down controllers during peer-to-peer
     networking.
   - Patch 4 walks the router subtree directly for rpm_complete in icm.c
     via tb_switch_for_each_port() and tb_port_has_remote(). This
     eliminates the global bus_for_each_dev() walk, drops the tb_bus_type
     dependency from icm.c, and allows moving tb_bus_type from the public
     include/linux/thunderbolt.h to the private tb.h header.
   - Patch 5 consolidates domain and NHI teardown into tb_nhi_remove(),
     making nhi_shutdown() static, balancing runtime PM references, and
     moving pm_runtime_allow() into pci.c.
   - Patch 6 moves Intel ICM mailbox functions and their command/mode
     enums into icm.c as static functions (icm_nhi_mailbox_cmd/mode),
     keeping nhi.h clean.
   - Patch 7 decouples ICM probing from the NHI core by introducing an
     optional .select_cm() hook in struct tb_nhi_ops.

2. Modularizing PCIe NHI & Making Ops Optional (Patches 8-9)
   - Patch 8 drops the hard "depends on PCI" from CONFIG_USB4, adds
     CONFIG_USB4_PCI (defaulting to USB4) to build PCIe NHI and ICM as
     thunderbolt_pci.ko, and exports the minimal set of remaining APIs.
     The "start_icm" module parameter is preserved in the core module
     as tb_start_icm to maintain backward compatibility with existing
     boot command lines, and <linux/export.h> is included across all
     exporting files.
   - Patch 9 makes struct tb_nhi_ops completely optional by introducing
     the TB_NHI_HAS_OP() helper macro and dropping the mandatory
     "if (!nhi->ops)" check in tb_nhi_probe(), allowing platform drivers
     to operate without an ops table.

3. Threaded Interrupt Support (Patch 10)
   - Patch 10 switches non-MSI-X interrupt handling to a threaded IRQ
     using devm_request_threaded_irq() with IRQF_ONESHOT. This keeps the
     interrupt line masked at the controller until the handler clears the
     ring status, preventing interrupt storms on level-triggered GIC
     interrupts used by platform controllers, while eliminating
     interrupt_work from struct tb_nhi.

4. Platform NHI Driver (Patch 11)
   - Patch 11 introduces CONFIG_USB4_PLATFORM (thunderbolt_platform.ko),
     adding support for memory-mapped USB4 NHIs via ACPI ("ACPI0015").
   - Supports an optional dedicated wakeup interrupt from an always-on
     power domain (registered via dev_pm_set_dedicated_wake_irq()).
   - Uses device_init_wakeup() to properly manage wakeup source lifecycle
     and avoid leaking wakeup objects on error and remove.

Differences since v4
====================
- Not include Patch 1, 12-14 in v4, since they are already picked up.
- In Patch 3: Made tb_switch_type static to switch.c and removed its
  declaration from tb.h; added XDomain checking in check_for_device() /
  tb_switch_has_children() to prevent premature controller power-down
  during peer-to-peer networking; used container_of_const() in
  tb_switch_uevent().
- In Patch 4: Replaced the global bus_for_each_dev() walk in icm.c with
  a direct router subtree walk, dropping the tb_bus_type dependency from
  icm.c and moving tb_bus_type from include/linux/thunderbolt.h to tb.h
  without exporting any new domain helpers.
- In Patch 5: Balanced pm_runtime_get_sync() with pm_runtime_put_noidle()
  in tb_nhi_remove(), moved pm_runtime_allow() from tb_nhi_probe() into
  nhi_pci_probe(), and added device_wakeup_disable().
- In Patch 6: Moved enum nhi_mailbox_cmd and enum nhi_fw_mode into icm.c,
  and renamed mailbox functions to icm_nhi_mailbox_cmd/mode().
- In Patch 8: Retained start_icm in the core module via tb_start_icm
  for ABI backward compatibility, and included <linux/export.h> across
  all exporting files per scripts/misc-check. If enable thunderbolt_pci.ko,
  it will be auto loaded when modprobe thunderbolt.ko
- Added Patch 10: Switched non-MSI-X interrupts to a threaded IRQ using
  devm_request_threaded_irq() with IRQF_ONESHOT, eliminating interrupt
  storms on level-triggered interrupts.
- In Patch 11: Used device_init_wakeup(dev, false) on teardown and error
  paths to prevent leaking wakeup sources, handled runtime PM safely,
  and ordered after the threaded IRQ patch.

Testing
=======
This series has been tested on MediaTek ARM64 SoC platforms with an
integrated platform USB4 NHI, verifying:
- Cold boot, device discovery, and tunnel allocation (PCIe, USB3).
- System/runtime suspend and wake-on-connect/disconnect/remote wakeup.
- Link training across wakeups with dual-retimer topologies.
- Concurrent sysfs deauthorization during disconnect events (verifying
  absence of WARN_ON splats).
- Modular builds with CONFIG_USB4=m, CONFIG_USB4_PCI=m, and
  CONFIG_USB4_PLATFORM=m, as well as built-in configurations.

Chunfeng Yun (9):
  thunderbolt: Prefix NHI core symbols with tb_ and tb_ring_
  thunderbolt: Internalize non-MSI-X interrupt request and work in NHI
    core
  thunderbolt: Encapsulate router device type checks in switch.c
  thunderbolt: Walk router subtree for rpm_complete
  thunderbolt: Consolidate domain and NHI teardown into tb_nhi_remove()
  thunderbolt: Move ICM mailbox functions to icm.c
  thunderbolt: Make nhi->ops optional
  thunderbolt: Switch non-MSI-X interrupt to threaded IRQ
  thunderbolt: Add platform NHI driver

Konrad Dybcio (2):
  thunderbolt: Decouple ICM probe from NHI core via .select_cm hook
  thunderbolt: Make PCIe NHI support opt-in

 drivers/thunderbolt/Kconfig    |  22 +++-
 drivers/thunderbolt/Makefile   |  10 +-
 drivers/thunderbolt/ctl.c      |   7 +-
 drivers/thunderbolt/domain.c   |  16 ++-
 drivers/thunderbolt/icm.c      | 113 +++++++++++++++++----
 drivers/thunderbolt/nhi.c      | 177 ++++++++++++++-------------------
 drivers/thunderbolt/nhi.h      |  36 ++-----
 drivers/thunderbolt/pci.c      | 128 ++++++++----------------
 drivers/thunderbolt/platform.c | 154 ++++++++++++++++++++++++++++
 drivers/thunderbolt/switch.c   |  55 +++++++++-
 drivers/thunderbolt/tb.h       |  19 +---
 drivers/thunderbolt/tunnel.c   |   2 +
 drivers/thunderbolt/xdomain.c  |   6 ++
 include/linux/thunderbolt.h    |   8 +-
 14 files changed, 487 insertions(+), 266 deletions(-)
 create mode 100644 drivers/thunderbolt/platform.c

-- 
2.45.2
