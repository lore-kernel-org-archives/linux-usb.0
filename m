Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798615795;
	b=GiqO0xTKE2Ccs5mbwFMsk/NC/XgRwXIdnUwBTRMNxwKWUjOnY1RmhVhk4NnCFwmToJX2
	 bAFIUk5w0EFg+C2BzRThKDhMYJCnb1foCvYd8L8QF6M5uwrbJIbHSxrLZSOxGJ1hvM84I
	 3tHMzr2dFGYkLY59lHe3FjENNP0/kPU17zTPAaE49kd7QsGMc8iR64UiSHmmNzEXkzblk
	 Z/KjeFmqtmZSTAT4cHsAJTPEM1QQ0Mj1i/13fv9dzPoFmowxUvA96Llr5PlCaRCisMJ5p
	 opIHHKJ0bSyWG/CzXj26vDo2NqDL4FvKORM60BsmTMXN5z8bZecUq6jjp6xlDJD4bbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=IO4edcHOQDZL1uzT3nZPuFjGlDRrx7N2t4FYigd3THk=;
	b=OemDSETLLnTFb5LeS9+UZF4z82dp8s/ClETrr4FCbPqHLAc1jOBmG3tqIcPpHrX7k7My
	 IIc0A0De8BtS/ElUcKv9fXd81niPneqMPmLQrVBtPG/Gv94I5w44qkdqR+BWrRJBrRMW+
	 qP3Xb7exC59Fgeh3oa2KXM8hk8+T65/nN0c0mXUrc0WTtfFmMQ3lEhgQ3tg7NRXqgigZ+
	 Uk0AD3A3drMVJ2XE+2AEwBokETxwUpzfyyXad+hxSAmAUSDQtHzaHf5OBL8LATANF4FUu
	 YSRTBJ4YoSLuIo1qkzeDjfDTAEvZJ7XhqhVgTzp0VGqA/Joc55wwMB3x2CZd6FK8fnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="amav/PlU";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B04606A68B
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 07:29:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55B04606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=amav/PlU
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6cf0c1da5adso7825955a12.3
        for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 23:29:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798615793; cv=none;
        d=google.com; s=arc-20260327;
        b=CjJO5d1ypAkgiBF13pH4ZgOo6mpBWqqx/QBAsfNzEF/zeW8RYYf/QJN81WaZcqXlXf
         plVHs6rigBthIwne1kaQI0Y9IZzXQmMZZIqmbfjdHqtMIZuCexh6dv6hRj3C3N5q+q/D
         L/ZVSDiEZ5iuN+4VPPxLcZrxAZ9864iaLG1ZnLT3wLsGv8MD/tyawoXhauMdhwI1AD/R
         TuzGlWKV5vBXEYbFDGM4bEAsmoheNcaWMfWHCAdt/8ulwIsEStAyeJTPbRDWjAFg8HE+
         EQ1cz1DYVx4lQ2a/77Eu8+sMxVYqEh/F/tGG7xCkRwAMW8R/xJbWRUCJjek16899cvoX
         qbcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
         :from:dkim-signature;
        bh=IO4edcHOQDZL1uzT3nZPuFjGlDRrx7N2t4FYigd3THk=;
        fh=JBjNdGCaXb34acLH7C1Sxbiu5Y751bo6wWM7qzMCOIk=;
        b=Legrr33zWsURz2yTLb1YZ2pRnLlNU3wYplZ77p8xV53YNFPghOg+asEDaDAG1Cg8xn
         TrPgDlfcR9IJWMcD2IlOi2dnIoCRt9cCqh/KNmY/nGZ5TP2ZymyPSrQ1f7/vkaCAmIxy
         3KIHPD3QzJkwlMuLEjSKIKFfibj+ISm+yGhv4QZ/PB+MXNDr+icdN+1tU4slehLXAERE
         Drkky6F1nhv4zVGmnsCH3KANqdpeKmIgN0+oRiJlRGpyf4lwZA6jHZjzO4U4U9f9yV10
         o44M3G7Ntf82Xkb+3LMCnmPlJ8oRHZMHPIFFnHhHyJPZ8ehtLcEVDJ9l/vcwSenoxQvw
         Uq8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798615793; x=1799220593; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IO4edcHOQDZL1uzT3nZPuFjGlDRrx7N2t4FYigd3THk=;
        b=amav/PlUsfFpY939u6NdNu0O2RJ0C2pMskKC6PL3QXbKpJsHoA3llZloIuOj987xNY
         K07+J38y6uEbKsIVym99HkT1xXHyM64M2SIWEBr2NnDPFiCVFsEf2ATib4Pgn/+gGhgC
         H+jooKgQswOe0IYabnQsZYb9+tmrsVRVQ3m6Y4eDoeffAofC9VzHvlfEX1dJ0oeDrbPa
         LXjmxCE2nbqMUK3WUlPdzzRiD9vpm9Cq1uhK35peu7HrxKq91WrujvrAIx5Jc2e2bFah
         eRBkhs7bcaMbbUjC6AcsoZsAlVuzaqz0iiZ876ekdBFcqPNrIXqoGbQHWPc1CuKsC1HV
         0snw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798615793; x=1799220593;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IO4edcHOQDZL1uzT3nZPuFjGlDRrx7N2t4FYigd3THk=;
        b=l/XMyXrw1lN2nf+LXUxKkhyQg/YORN/sghq5k3qfbZiLhCQdZ9gJoeLpJ2hOf0L0rH
         abglu4Aw1fPm33ZejgYB0GUPdId3fiwgJ7Z3ygZVWoSJGg6lS4cYolGjnTanPuKNhOrA
         cpVkSaly0vgm+Nv4MifWmTvM1TCFnzfkcX9BWwxY4Y5pZAojCPdMd0Nu/SsuIMLcAhmh
         mk7wFM5Z/H/y63dW16l2LGAR9eKsJJh0cVzQOaPq9UZGj+kz6e2ho6Vk10FeMxr0IKTN
         KklHev0NU5NfpNm1v1AL8RCdTu2vxe/wSqkUtmzg+VskXGz+xvG5UN8V/fLZPZdIZ2jA
         /Orw==
X-Forwarded-Encrypted: i=1; AL+hErGsKVRoQRYi/bPaIRMU1tTUniQzE0qe31XCtYQyrwLZtfeqNEcHwdoVVU/JlKJR+Ga6dIkvjMM3JUk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtQv7/bMXJwIDBS5pvsYY/SLAWRGwsPS+vmRvYJ8ue0uAWAhYX
	fcx9W5/h95WSisLNy0EphksiDhc7HMaosqmUuATNL6OC51NgYJViy36+NutGqNjbdbdZQZJtife
	jADBqU7RojSDQtwomnXGstg8OV29phD8=
X-Gm-Gg: AZFdTZfw87Md3O/Qd+0/wkgXbzco0/nsRRUXapbLSoHKqwW6+giaLB/WjYKNk7Mxy8W
	BMMEuya+RlKdNEFuC5AneXMDj1NEK6pmkbjU2VFIvkfHS23fOMPXPdDiWCjW5om27xiNKhMxrfp
	KAYN3rx78PpxeXK0029Xycl7iUg0doAILiwhaY7oF53ec+lGeOTVchGx+qeM8+ATfb90mrDZBRD
	Psgn64TjqJ0C7NXl91Iu6KabBY4hI/cc+4+Z4hR14DEPasG9lkVhi79tISYn94WVs75rYrU4g1L
	LnVNWofcgx5jIptyVY2Asnb+cMdkn16QjQtaHeMxnvG++cZvKEZPm8hvg7uP8y1DqxDD1MdAVT6
	CsZcVIomMb/iD57ydLqivIpLwQVF9dAVbZmNWZxECbwRchymv78i7DxCn6FvK8C4WnPc/hmEVmv
	+BcCo3CWzxjFc4tA==
X-Received: by 2002:a17:907:3f8d:b0:c51:e6ed:9e0c with SMTP id
 a640c23a62f3a-c59ea8013a7mr1594108866b.12.1798615792368; Tue, 29 Dec 2026
 23:29:52 -0800 (PST)
Received: from 844359873254 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 01:29:51 -0600
From: Marco Sousa <marcomsousa@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CAHRsBfatWhVnznVyZAh3e9JkJ+P2d1R-TPUB3w9BCVd+5T_U0A@mail.gmail.com>
References: <20261228-amd-usb4-rp-no-msi-v3-0-d97ed5239f2a@kernel.org> <CAHRsBfatWhVnznVyZAh3e9JkJ+P2d1R-TPUB3w9BCVd+5T_U0A@mail.gmail.com>
Date: Wed, 30 Dec 2026 01:29:51 -0600
X-Gm-Features: Aa3M54quFIdIg4iFuASJgMbjFQ1kIRM-7Kq-9sAooeBhR7C9CQ399BfTn_fEi48
Message-ID: <CAHRsBfb6MPfK8kYPnf3f+m4HvHdir33W5TPHb_StxkdEF2sWZg@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] PCI: Disable PME IRQ in D3 on AMD USB4 tunneled
 Root Ports
To: superm1@kernel.org
Cc: westeri@kernel.org, lukas@wunner.de, bhelgaas@google.com, 
	jcurzone@gmail.com, linux-pci@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, tglx@kernel.org, 
	mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com, 
	x86@kernel.org, SHD-ISAC@outlook.com, igotmysoul@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Mario, Mika, Lukas, Joe, all,

Following up on my [PATCH v3 0/3] test report, I prototyped and tested
two approaches on v7.3.6-arch1 (local usb4-dock-pre-enum workaround
disabled, gpe1A=0 throughout) on my ASUS Zenbook S 16 (UM5606WA, Strix
Point, BIOS UM5606WA.321, 0000:00:01.1/0000:00:01.2 [1022:150a], FADT
PCIEXP_WAK=0) with an HP Thunderbolt Dock G4 (8086:0b26 + igc
8086:5502):

  - Option 1: drivers/thunderbolt -- asynchronously resume linked PCIe
    ports via pm_request_resume() on host PCIe tunnel changes.
  - Option 2: drivers/pci/pci-acpi.c -- return false from
    acpi_pci_bridge_d3() for AMD USB4 Root Ports when FADT
    PCIEXP_WAK=0.

Short result: Option 1 passed cold boot, awake hotplug, and real
s2idle with zero idle power regression and zero kernel warnings.
Option 2 worked on cold boot and awake hotplug, but kept both Root
Ports and both NHIs stuck in D0 during runtime and s2idle, and hit
three kernel WARNINGs on s2idle resume.

Side-by-side comparison
-----------------------

Option 1 (drivers/thunderbolt -- tb_acpi_resume_pcie_ports()):
- Cold boot (0000:00:01.1): PASS. 0000:00:01.1 resumed D3cold -> D0 in
  0.05 ms after PCIe tunnel activation (10.648 s); pciehp reported
  Link Up at 10.657 s (8.9 ms); 0000:01:00.0 + igc/enp96s0 came up at
  1000 Mbps. Unused 0000:00:01.2 and NHI1 (0000:c6:00.6) stayed in
  D3cold.
- Awake hotplug (after unplug -> full D3cold on 00:01.1, XHC3, NHI0):
  PASS. Replug resumed 00:01.1 and brought Link Up in 9.5 ms
  (enp96s0 UP), gpe1A=0.
- Real s2idle (rtcwake 15 s, no workaround): PASS.
  Last S0i3 Status: Success, Time in S0i3: 14274566 us,
  pm_wakeup_irq: 9. Both 00:01.1 and 00:01.2 entered D3cold cleanly,
  0 kernel warnings, enp96s0 stayed UP, and dock DP stayed on DP-9.
- Note on the inline diff below: the tested binary hooked
  tb_tunnel_pci() and tb_disconnect_pci(). For the RFC below I routed
  teardown through tb_deactivate_and_free_tunnel() (case
  TB_TUNNEL_PCI:) and called it from tb_disconnect_pci() so surprise
  unplug from D3cold is also covered. That revision is compile-tested
  (acpi.o, tb.o) and checkpatch-clean (0 errors, 0 warnings).

Option 2 (drivers/pci/pci-acpi.c -- acpi_pci_bridge_d3() = false):
- Cold boot (0000:00:01.1): PASS in 0.3 ms via native IRQ 33.
- Awake hotplug (replugged onto 0000:00:01.2 / NHI1): PASS in 0.26 ms
  via native IRQ 34.
- Regression 1 (runtime idle power): 0000:00:01.1, 0000:00:01.2,
  0000:c6:00.5 (NHI0), and 0000:c6:00.6 (NHI1) all stayed in D0
  (runtime_suspended_time = 0 ms) throughout awake uptime, even when
  undocked, because the consumer->supplier device_link from 00:01.x
  prevents NHI0/NHI1 runtime suspend.
- Regression 2 (s2idle): Because pci_bridge_d3_possible() also governs
  system suspend, neither 00:01.1 nor 00:01.2 entered D3cold in
  s2idle. S0i3 still completed (13526947 us), but on resume
  irq/34-pciehp fired "Slot(0-1): Card not present" mid
  pci_pm_resume_noirq and triggered three kernel WARNINGs:
    1) free_irq(): "Trying to free already-free IRQ 148" via igc_remove
    2) pci_disable_device() WARNING
    3) amdgpu link_set_dpms_on_post_enable_link() WARNING (the DP
       tunnel also shifted DP-9 -> DP-10 across resume)

Summary table
-------------

  Metric             Option 1 (thunderbolt)  Option 2 (pci-acpi)
  Cold boot          PASS (8.9 ms)           PASS (0.3 ms)
  Awake hotplug      PASS (9.5 ms)           PASS (0.26 ms)
  Idle D3cold        Yes (00:01.2/NHI1)      No (all 4 stuck in D0)
  s2idle / S0i3      PASS (14.27 s)          PASS (13.53 s)
  D3cold in s2idle   Yes (00:01.1 & 00:01.2) No (neither)
  dmesg WARNINGs     0                       3 on resume

Does the drivers/thunderbolt pm_request_resume() approach (Option 1)
look like the right direction upstream, complementary to Mario's
[PATCH v3 0/3] D3 PME IRQ cleanup?

Joe, if you have a chance, I would be interested to know whether the
patch below also resolves awake hotplug on your Strix Halo ProArt
PX13 (BIOS HN7306EAC.314).

Thanks,
Marco

-- >8 --
From: Marco Sousa <marcomsousa@gmail.com>
Date: Wed, 30 Dec 2026 08:28:00 +0100
Subject: [PATCH RFC] thunderbolt: Resume linked PCIe ports on host
PCIe tunnel changes

On AMD Strix Point and Strix Halo platforms (1022:150a, FADT
PCIEXP_WAK=0), tunneled USB4 PCIe Root Ports advertise
HotPlugSupportInD3=1 and latch PMCSR.PME_Status internally on PCIe
tunnel transitions, yet no wake interrupt (native PME MSI, ACPI GPE
0x1A, or PM1_STS[PCIEXP_WAKE_STS]) is delivered while the Root Port
is in D3cold.

When the software connection manager activates or deactivates a host
PCIe tunnel, the linked Root Port remains stranded in D3cold: on
awake hotplug downstream PCIe devices never enumerate until config
space is touched, and on s2idle the mid-suspend runtime resume of the
Root Port triggers a pciehp hot-add race and hard hang.

Add tb_acpi_resume_pcie_ports() to asynchronously request a runtime
resume (pm_request_resume()) of PCIe Root/Downstream Ports whose ACPI
"usb4-host-interface" property references the NHI. Call it from
tb_tunnel_pci() on host-router PCIe tunnel bring-up and from
tb_deactivate_and_free_tunnel() for TB_TUNNEL_PCI teardown (and route
tb_disconnect_pci() through tb_deactivate_and_free_tunnel() so both
explicit disconnect and surprise unplug are covered).

Link: https://bugzilla.kernel.org/show_bug.cgi?id=222327
Signed-off-by: Marco Sousa <marcomsousa@gmail.com>
---
 drivers/thunderbolt/acpi.c | 56 ++++++++++++++++++++++++++++++++++++++++++++++
 drivers/thunderbolt/tb.c   | 14 ++++++++----
 drivers/thunderbolt/tb.h   |  2 ++
 3 files changed, 68 insertions(+), 4 deletions(-)
---
diff --git a/drivers/thunderbolt/acpi.c b/drivers/thunderbolt/acpi.c
index 53546bc47..6dbe76f3e 100644
--- a/drivers/thunderbolt/acpi.c
+++ b/drivers/thunderbolt/acpi.c
@@ -110,6 +110,62 @@ bool tb_acpi_add_links(struct tb_nhi *nhi)
 	return ret;
 }

+static acpi_status tb_acpi_resume_pcie_port(acpi_handle handle, u32 level,
+					    void *data, void **ret)
+{
+	struct acpi_device *adev = acpi_fetch_acpi_dev(handle);
+	struct fwnode_handle *fwnode;
+	struct tb_nhi *nhi = data;
+	struct pci_dev *pdev;
+	struct device *dev;
+
+	if (!adev)
+		return AE_OK;
+
+	fwnode = fwnode_find_reference(acpi_fwnode_handle(adev),
+				       "usb4-host-interface", 0);
+	if (IS_ERR(fwnode))
+		return AE_OK;
+
+	if (dev_fwnode(nhi->dev) != fwnode)
+		goto out_put;
+
+	dev = acpi_get_first_physical_node(adev);
+	if (!dev || !dev_is_pci(dev))
+		goto out_put;
+
+	pdev = to_pci_dev(dev);
+	if (pci_is_pcie(pdev) &&
+	    (pci_pcie_type(pdev) == PCI_EXP_TYPE_ROOT_PORT ||
+	     pci_pcie_type(pdev) == PCI_EXP_TYPE_DOWNSTREAM)) {
+		dev_dbg(nhi->dev, "resuming tunneled PCIe port %s\n",
+			dev_name(&pdev->dev));
+		pm_request_resume(&pdev->dev);
+	}
+
+out_put:
+	fwnode_handle_put(fwnode);
+	return AE_OK;
+}
+
+/**
+ * tb_acpi_resume_pcie_ports() - Resume PCIe ports linked to @nhi
+ * @nhi: Pointer to NHI
+ *
+ * Asynchronously runtime-resumes PCIe Root/Downstream Ports whose ACPI
+ * "usb4-host-interface" property references @nhi. This ensures tunneled
+ * PCIe ports do not stay stranded in D3cold on platforms where PCIe
+ * tunnel bring-up or teardown does not deliver a PME/GPE wake event.
+ */
+void tb_acpi_resume_pcie_ports(struct tb_nhi *nhi)
+{
+	if (!has_acpi_companion(nhi->dev))
+		return;
+
+	acpi_walk_namespace(ACPI_TYPE_DEVICE, ACPI_ROOT_OBJECT, 32,
+			    tb_acpi_resume_pcie_port, NULL, nhi, NULL);
+}
+
 /**
  * tb_acpi_is_native() - Did the platform grant native TBT/USB4 control
  *
diff --git a/drivers/thunderbolt/tb.c b/drivers/thunderbolt/tb.c
index 4e5d0578f..cebc3c1f4 100644
--- a/drivers/thunderbolt/tb.c
+++ b/drivers/thunderbolt/tb.c
@@ -1760,9 +1760,14 @@ static void
tb_deactivate_and_free_tunnel(struct tb_tunnel *tunnel)
 		tb_reclaim_usb3_bandwidth(tb, src_port, dst_port);
 		break;

+	case TB_TUNNEL_PCI:
+		if (!tb_route(src_port->sw))
+			tb_acpi_resume_pcie_ports(tb->nhi);
+		break;
+
 	default:
 		/*
-		 * PCIe and DMA tunnels do not consume guaranteed
+		 * DMA tunnels do not consume guaranteed
 		 * bandwidth.
 		 */
 		break;
@@ -2276,9 +2281,7 @@ static int tb_disconnect_pci(struct tb *tb,
struct tb_switch *sw)

 	tb_switch_xhci_disconnect(sw);

-	tb_tunnel_deactivate(tunnel);
-	list_del(&tunnel->list);
-	tb_tunnel_put(tunnel);
+	tb_deactivate_and_free_tunnel(tunnel);
 	return 0;
 }

@@ -2322,6 +2325,9 @@ static int tb_tunnel_pci(struct tb *tb, struct
tb_switch *sw)
 	if (tb_switch_xhci_connect(sw))
 		tb_sw_warn(sw, "failed to connect xHCI\n");

+	if (!tb_route(down->sw))
+		tb_acpi_resume_pcie_ports(tb->nhi);
+
 	list_add_tail(&tunnel->list, &tcm->tunnel_list);
 	return 0;
 }
diff --git a/drivers/thunderbolt/tb.h b/drivers/thunderbolt/tb.h
index 4373336d9..5eb823b6f 100644
--- a/drivers/thunderbolt/tb.h
+++ b/drivers/thunderbolt/tb.h
@@ -1510,6 +1510,7 @@ void tb_check_quirks(struct tb_switch *sw);

 #ifdef CONFIG_ACPI
 bool tb_acpi_add_links(struct tb_nhi *nhi);
+void tb_acpi_resume_pcie_ports(struct tb_nhi *nhi);

 bool tb_acpi_is_native(void);
 bool tb_acpi_may_tunnel_usb3(void);
@@ -1523,6 +1524,7 @@ int tb_acpi_power_on_retimers(struct tb_port *port);
 int tb_acpi_power_off_retimers(struct tb_port *port);
 #else
 static inline bool tb_acpi_add_links(struct tb_nhi *nhi) { return false; }
+static inline void tb_acpi_resume_pcie_ports(struct tb_nhi *nhi) { }

 static inline bool tb_acpi_is_native(void) { return true; }
 static inline bool tb_acpi_may_tunnel_usb3(void) { return true; }
