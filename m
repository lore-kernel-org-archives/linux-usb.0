Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073409;
	b=jqULxCtTIfhLNWX8WTIQLsZRS0XhMZwECRAvrWOGLr+S5AvlptOPUrSedrJ77OO9qPmA
	 yrcYnSUyoJBLOd2eZsvVCIhMzPT0EuKPaBEk09p/BboQQ86AQrZmThJ53cCZOpBzyJCg1
	 oJqBIRxW+fEAA2ZV0q+7H6CiMhnB0xUnnoTJEPZTbEI/lz1d1AsjaPFOW3XfPfoKad0IZ
	 /dJYY2qWyZ2StTQyd1llIoFRqfdDPXUiUcu8/7Vaa+Q0Dx6/UZ2T2ay5VtrYfSLtTFvSo
	 95kHv879XxasZEDj/Kdi+3h5PQD8b/N+5/kydVQ/DeX4A6GnaYj60WxtLEt9ajSwJxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=N+0bh09KFPBPnxqltQzL8qjXJkXL1+KIH3yrN+Dr/oM=;
	b=dR7QbiwPIwT21QHKDnkBu7yJeW77gP013OJHHnhdddPdQCM6q5mtctNducq6B9R+Ovrl
	 Dc5//fZVMyQiJjR0zDR7358JgmoV6RVfq4pIZuOysW7VXiapNJb5nvZau1mGhoVhsvKKQ
	 s2whiwZp+ODvtvLGX80Z0zBqmt3nEIxTfXRvdcUrlMflQpI9V32cxFMq0Zb1LSje9ED28
	 ff+2rCu8zcWZ4zbqImO2oDgV/uECJ1E0d2/E+0R/x094wanUPBRf3J+2dqs+qbA0CsWPb
	 5IvyN8n81CH6KgQ4uddJGU8VxSOhSBKurPYSomrANkAywJ/jfRGggX5DHbngCI48f/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m21SaOP8;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA49606A31A
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 21:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFA49606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m21SaOP8
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5126505cb3so1482945566b.0
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 13:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073407; x=1796678207; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=N+0bh09KFPBPnxqltQzL8qjXJkXL1+KIH3yrN+Dr/oM=;
        b=m21SaOP8Sb4kACSuaxV4Mm77vtrE6WXWgnZtBujIdhKkUIqHezEtJdOeoKQG56+ydl
         KSZuT6ARsUeSCjcgGVCAyPhMm9//KB1BHDWxq28HYtfCpOQxr+nce6hRvBnnkck2Xw8s
         uxfrTActXk5o6Hg2kSSAFPNomGuOVn3XaySQPY7zffVd7Ee/H0XK4GBEC3Vg91tDrw9R
         WO6STIyy++7FY4xVK5bcknYKmFEFj3uxsw9QHXBDaswnzEVVOcnCnZcJobUd/qUqQpy3
         NvFjdbsTclbOZgpDPpL1Gl7L9o7bTkRE79RAeDg5KbghzCPJmpWq0Jh25pQe4NzZZafp
         spIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073407; x=1796678207;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N+0bh09KFPBPnxqltQzL8qjXJkXL1+KIH3yrN+Dr/oM=;
        b=Az0wejplxB3vGEPz61MonO38pYmFCNgS46xS8uDQCn5VrTNLbGYeK418wmVvYAjYHI
         QmzOV1BqYwh300HE7FUtd8cEDFY/HH2gkkl1ZGlXGGPdUDtl6GiCeFw3jc6AC3vc8pHy
         OMGHtTuP2BtaRkiJPjo5B4JatOm5i4hQgyidNhx7QiBZAkhOXNaC3wuS/W5QONpe+HEE
         uCrOL4xCrpU5MKs+gU2TSoCBAsqOn5IjUYvxtjWPcU1dL4f/pmtvBgiUoF7bXHpx3Ksh
         V/PnPBLIq0r9iQOGfQT9omsnnNNNV/wM89VJBU9b75z7yLJrCgsyuKvhu/0rd8WvJC+K
         UH4Q==
X-Gm-Message-State: APuU4Z+igv4fANoyIUQx5dtmRtngJ4HYHVCYXOCMWAdSjXD1MrT54b0T
	kdgab/rmogbK6n6fYBnSSz9bptuWqkzVPSLiW5Nsc0kucSJhaq6s9Ow3
X-Gm-Gg: AZFdTZdY8iqdfX3x9KeahLE/3/YMD7TTxYcwHACjhWWlDufPrMhWvx+11o0+LPstkGW
	t0kWloUF4uuIkL7hQnIdnQTrPmkXTIbDqQ7lFJ6F2Z4pL/LBXhLUca90fLfsTnwxl7M4nUbQLiH
	YpSvpgz8JWxAY5lViOlsbUdYMaC9acj2yMShZaugf3ioM3Wrs+5tdTIeoZ5Vj6FiamrQvQ5Lxha
	ZmP1XEbX9lj1REgiSKMP80UjZ+7S36jPK0NQttBTBXLHpYGjSpb/Zgkbc8d9PV+PFxmb8iYeMKz
	B0oEoHGLc2xWXJL4esibS5w8JE8MoRHgbdmlTN3wSUlAUOMDq/gFrb+QcoQtnTbvBu7WgLdezQF
	2QSxNLVZJqN6HbhanVq4Q7yTFul28QAwxJvbDq+DogRlmRJd00245jMESpM9MerqenHzDjX7QuL
	EQeRZCwaaeemGLc5H520oEknBUsbKfKmJ9z//LeuGqMhelRUCmbSvdmkRSY58pcfdj/q7hg3ieX
	h1QXCiiZ+fOOadFmJ7rFLS8xw43OO06a7YyK2s4pJc9SajzaExzBFF0FP/UrBPxEN6l/Y+Mu+gJ
	f2vJAUfHoi1JTj0GNAoxdo+W1Mn/HTLsHZBOpzth5nZyOWROdqgM610SZUAq5HVOVj8BWnTUt+1
	U1gn/mpHCFlrB7RYScXrOAmMACOvXGUFK1SSRT7yR
X-Received: by 2002:a17:907:1c81:b0:c3f:7e8:235d with SMTP id a640c23a62f3a-c513a4b0ca4mr2767269566b.5.1796073406894;
        Mon, 30 Nov 2026 13:16:46 -0800 (PST)
Received: from smtpclient.apple (77-252-232-254.static.ip.netia.com.pl. [77.252.232.254])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc2d97sm1175335966b.59.2026.11.30.13.16.46
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 13:16:46 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.31\))
Subject: Re: thunderbolt: eGPU enclosure (HP Omen Accelerator GA1-10)
 disconnects ~1s after authorization on Alder Lake-P TB4 (Newline OPS), works
 on Windows
From: Piotr Szmitkowski <pszmitkowski@gmail.com>
In-Reply-To: <20261130054343.GE953667@black.igk.intel.com>
Date: Mon, 30 Nov 2026 22:16:35 +0100
Cc: linux-usb@vger.kernel.org,
 Andreas Noever <andreas.noever@gmail.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Yehezkel Bernat <YehezkelShB@gmail.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <F273B90D-D44E-4390-B135-6FE37A927918@gmail.com>
References: <23EBA1B2-A14E-4EE8-8CB1-FDEA2147AC86@gmail.com>
 <20261130054343.GE953667@black.igk.intel.com>
To: Mika Westerberg <mika.westerberg@linux.intel.com>
X-Mailer: Apple Mail (2.3901.300.31)

By all means,

=
https://tb-collector.1500100.xyz/r/20261130-183248-b857bcf4/archive.tar.gz=


I=E2=80=99ve conducted several runs, using live cd of Fedora and Cachy, =
you can find them all here:
https://tb-collector.1500100.xyz

Let me know if I can improve report to help.

Yes, it=E2=80=99s vibe coded silly, but=E2=80=A6 in love and war=E2=80=A6=20=


Pozdrawiam,
Piotr Szmitkowski
pszmitkowski@gmail.com


> On 30 Nov 2026, at 06:43, Mika Westerberg =
<mika.westerberg@linux.intel.com> wrote:
>=20
> Hi,
>=20
> On Sun, Nov 29, 2026 at 09:56:08PM +0100, Piotr Szmitkowski wrote:
>> Hi,
>>=20
>> An HP Omen Accelerator eGPU enclosure (Thunderbolt 3) connects to the
>> Thunderbolt 4 controller of an Alder Lake-P OPS module, is authorized
>> successfully, and is then disconnected again about one second later.
>> The cycle repeats every ~3 seconds, so the PCIe tunnel never stays up
>> and the GPU never appears in lspci. The same enclosure, cable and =
port
>> work correctly under Windows on the same machine.
>>=20
>> =3D=3D Hardware =3D=3D
>> System:   Newline Interactive Inc, product "OPS" (OPS slot-in PC =
module
>>          for an interactive display), board "AlderLake"
>> CPU:      12th Gen Intel Core i7-1260P (Alder Lake-P)
>> BIOS:     Insyde, version 104, 10/11/2023
>>          (no Thunderbolt options exposed in the BIOS setup)
>> TB host:  00:0d.3 Alder Lake-P Thunderbolt 4 NHI #1
>>          00:0d.0 Alder Lake-P Thunderbolt 4 USB Controller
>>          00:07.0 / 00:07.3 Alder Lake-P Thunderbolt 4 PCIe Root Ports
>> Retimer:  vendor=3D0x8087 device=3D0x15ee (host-side, 0-0:3.1)
>> Device:   HP GA1-10-Accelerator (Thunderbolt 3), vendor=3D0xf0 =
device=3D0xa66
>> Link:     rx/tx 20 Gb/s =3D 1 lane * 20 Gb/s (as reported by boltctl;
>>          one would expect 2 lanes)
>> Security: domain0 security level "user", IOMMU enabled, bolt policy =
iommu
>>=20
>> =3D=3D Software =3D=3D
>> Distro:   Bazzite 45.20261125 (Kinoite, Fedora 45 based, rpm-ostree)
>> Kernel:   7.3.5-ogc3.1.fc45.x86_64 (distribution kernel with extra =
patches;
>>          see "Open questions" below)
>> bolt:     boltd, auto-authorization via policy iommu
>> Extra kernel command line tried (no change in behaviour):
>>  pcie_ports=3Dnative =
pci=3Drealloc,assign-busses,hpbussize=3D0x33,hpmemsize=3D
>> 128M,hpiosize=3D4K,pcie_bus_perf
>> fwupd:    no firmware updates available (System Firmware, USB4 =
Retimer)
>>=20
>> =3D=3D What happens =3D=3D
>> 1. Device is plugged in (enclosure powered), kernel logs:
>>     thunderbolt 0-3: new device found, vendor=3D0xf0 device=3D0xa66
>>     thunderbolt 0-3: HP GA1-10-Accelerator
>> 2. boltd authorizes it:
>>     auto-auth: authorization successful (status: authorized, flags: =
0)
>> 3. About one second later the device is gone:
>>     thunderbolt 0000:00:0d.3: 0:4: failed to reach state TB_PORT_UP. =
Ignoring
>> port...
>>     thunderbolt 0-0:3.1: new retimer found, vendor=3D0x8087 =
device=3D0x15ee
>>     thunderbolt 0-0:3.1: retimer disconnected
>>     thunderbolt 0-3: device disconnected
>> 4. The sequence repeats roughly every 3 seconds.
>>=20
>> Excerpt of kernel log (unfiltered log attached/below):
>>=20
>>  [161788.075715] thunderbolt 0000:00:0d.3: 0:4: failed to reach state
>> TB_PORT_UP. Ignoring port...
>>  [161788.319956] thunderbolt 0-0:3.1: new retimer found, =
vendor=3D0x8087 device=3D
>> 0x15ee
>>  [161788.503106] thunderbolt 0-0:3.1: retimer disconnected
>>  [161788.506150] thunderbolt 0-3: device disconnected
>>  [161789.842062] thunderbolt 0-3: new device found, vendor=3D0xf0 =
device=3D0xa66
>>  [161789.842067] thunderbolt 0-3: HP GA1-10-Accelerator
>>  (repeats)
>>=20
>> boltd log for the same cycle:
>>  connected -> auto-auth ok -> authorize: finished: ok (status: =
authorized)
>>  -> disconnected (about 1 s later)
>>=20
>> =3D=3D Debug log of one cycle (thunderbolt dynamic debug enabled) =3D=3D=

>> Device: Thunderbolt 3 switch 8086:1578 (TB version 2, NVM 25.0), HP =
GA1-10.
>> Timeline, relative to the hotplug event on port 0:3:
>>=20
>>  701.986  0:3 hotplug: is connected, link is up (state: 2)
>>  702.564  new device found, vendor=3D0xf0 device=3D0xa66, NVM version =
25.0
>>  702.559  3: current link speed 20.0 Gb/s, symmetric, single lane
>>  702.566  0:4: is connected, link is not up (state: 1), retrying...
>>   ... (10 retries, ~104 ms apart)
>>  703.606  0:4: failed to reach state TB_PORT_UP. Ignoring port...
>>  703.610  0:3: reading NVM authentication status of retimers
>>  703.850  0-0:3.1: new retimer found, vendor=3D0x8087 device=3D0x15ee
>>  703.850  0:3: disabling sideband transactions
>>  703.951  0:9 <-> 3:6 (PCI): activating; PCIe Down/Up paths: =
activation
>> complete
>>  703.959  3:1: xHCI connected / 3: xHCI connect request
>>  704.017  acking hot unplug event on 0:3          (~60 ms after xHCI =
connect)
>>  704.017  0-0:3.1: retimer disconnected
>>  704.017  0:3: switch unplugged -> PCI tunnel deactivated
>>  704.020  0-3: device disconnected
>>=20
>> Observations:
>> - The PCIe tunnel is set up successfully and completes activation. =
The
>>  unplug is reported by the device side (hot unplug on 0:3) roughly 60 =
ms
>>  after the "xHCI connect request" to the device and about 70 ms after =
the
>>  PCIe tunnel finished activating.
>> - The second lane (adapter 0:4) never leaves the "connecting" state, =
so the
>>  link stays a single 20 Gb/s lane and lane bonding is not possible.
>> - The drop does NOT depend on authorization or on the PCIe tunnel. =
During
>>  early boot (initrd, before boltd runs, device unauthorized, no =
tunnel)
>>  the same sequence happens:
>>    [    3.635187] thunderbolt 0-3: new device found, vendor=3D0xf0 =
device=3D0xa66
>>    [    4.679682] thunderbolt 0000:00:0d.3: 0:4: failed to reach =
state
>> TB_PORT_UP. Ignoring port...
>>    [    4.935086] thunderbolt 0-0:3.1: new retimer found, =
vendor=3D0x8087 device
>> =3D0x15ee
>>    [    5.097336] thunderbolt 0-0:3.1: retimer disconnected
>>    [    5.114747] thunderbolt 0-3: device disconnected
>> - In every cycle (authorized or not) the link drops about 100-170 ms =
after
>>  "new retimer found" (retimer scan on port 0:3: "reading NVM
>>  authentication status of retimers", "disabling sideband =
transactions").
>>  Examples: 4.935 -> 5.097, 7.812 -> 7.917, 13.392 -> 13.553,
>>  30.297 -> 30.464, 33.138 -> 33.283, 35.934 -> 36.102.
>>  When a tunnel was attempted, the PCIe activation sometimes also =
failed
>>  with "PCIe Down path activation failed: -107" (device already gone).
>> - boltd (0.9.11, security level "user", "force power support: no") =
shows
>>  the same loop; one authorization even failed with status auth-error
>>  because the device vanished while the authorize write was in =
progress
>>  ("authorize: finished: FAIL (status: auth-error ...)"), and in one =
cycle
>>  the device state went "authorized -> unknown" right before =
disconnecting.
>> - So the xHCI connect request and the PCIe tunnel look like =
bystanders;
>>  the trigger seems to be the retimer enumeration / sideband access on
>>  this platform, or whatever the enclosure does at that moment.
>> - The device is an Alpine Ridge-class TB3 device (8086:1578, NVM =
25.0).
>> - The same enclosure works under Windows on the same machine and =
port.
>> - Enclosure works on M1 Mac
>>=20
>> =3D=3D sysfs snapshot (/sys/bus/thunderbolt/devices) =3D=3D
>>  0-0 (host router):  vendor INTEL, device Gen12, generation 4 (USB4),
>>                      authorized 1
>>  0-3 (enclosure):    vendor HP, device GA1-10-Accelerator, generation =
3,
>>                      authorized 0, rx_lanes 1, tx_lanes 1,
>>                      rx_speed 20.0 Gb/s, tx_speed 20.0 Gb/s
>>  lspci with the enclosure gone shows no devices behind the =
Thunderbolt
>>  root ports 00:07.0 / 00:07.3 (bus ranges 01-33 and 34-66 are empty).
>>  lspci -vvnn (full output available) shows on both root ports: AER
>>  status clean (UESta/CESta empty), DPC not triggered (DpcSta =
Trigger-),
>>  link down (DLActive-), 2.5 GT/s x4 capability. So no PCIe-level =
errors
>>  are recorded; the failure looks confined to the Thunderbolt link =
layer.
>>  Note: with pcie_aspm=3Doff the firmware's "ASPM L1 Enabled" setting =
is
>=20
> Can you please try with the mainline and drop all non-standard command =
line
> options especially pcie_aspm=3Doff which in fact disables your whole =
native
> PCIe support. Just keep "thunderbolt.dyndbg=3D+p" and then repro and =
share
> full dmesg?


