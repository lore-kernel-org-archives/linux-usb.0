Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796770610;
	b=jOKd4hRSG3FZr6U46sA2Q+TxAErMape5HDKWOk3FWDAl/lmzHctcKybAnziv0G/a4lQe
	 pyfXLjpq2sS/sj0XNAWNUFfJn4xfJjLPh1PMg8eMlfP56OxtntW34mnCXxMJZKnOFBnJQ
	 o8+U9J0i81v7/zwPbVgDT86LHsukxH1p3vGe7okEzP53tQY8E91J/Jgv0LYdwbUDUYpH5
	 w9t7Yv6B6zMt0MWFoOBII5RjCFkZjinLS5mMSiwyjQt1QEad7Ygfy6bkWTlpDzrmMcar2
	 tVPtbU8OL/QyUnMlp/Jv4ihvY3Cw6z/I9Zd8m0hzBwQ7g7On4aKQTPL+Nyi+WRLv+NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770610;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=KgB+04kSjTIA8FkehuRSF/nrFV1PUZUeedPLPn4qhec=;
	b=FIOhHdCqetbO/cqKqNepyB1uhsaAHhXY1MUWqPeejmG8rcuJt3Kqk303ZYJ5CzX7L38S
	 NkWvYrLBb/sE7dYfG+/OduTKvyCyWcDYw13Gs7kH8Eh5yZyuCwqOJ7TgI68eMk7lxnI+O
	 YeJiQP6B3UWpx/8t1j4Iy4QX2iswVzVb7Nbw0VXFaHXHJLZAZDdULX2nWkAoZPkhM0gGu
	 2JXDMsx/vwVebN2t+dXqrw5d33Q4xiFI3IICBpFWaD5E3YagtKVm3boovMwM5tmBV4wx5
	 LMzGiOakhbpNSlwHHRh6bi50hAFDVoa2temzmQTaywQThqyPtpe6MTt+/W8h+ilY09Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bojanowski.me;
	spf=pass smtp.mailfrom=bojanowski.me;
	dkim=pass header.d=bojanowski.me header.i=@bojanowski.me header.a=rsa-sha256 header.s=MBO0001 header.b="cCK/AEGC";
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A1B8606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 22:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A1B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bojanowski.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bojanowski.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bojanowski.me header.i=@bojanowski.me header.a=rsa-sha256 header.s=MBO0001 header.b=cCK/AEGC
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jkZ8k6StczMlYy;
	Tue, 08 Dec 2026 23:56:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bojanowski.me;
	s=MBO0001; t=1796770598;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=KgB+04kSjTIA8FkehuRSF/nrFV1PUZUeedPLPn4qhec=;
	b=cCK/AEGCrr6Ls/KlIsEydpiKEyNOg4LyKYqrTZHbxzACaQ51BmBRD7Uf09PEUe1xmU4Ofc
	NDO4u8d2gNJhMTEZR+t/H14wpVxV9fiD8Rw1NikyEq4pDpumjmYFAaCYvEunrgwC+zLm+S
	G+S6rT6TIwnrpvtg1HBeoXfv9aJ9Ouh/0RVJfCqh+fWR8Yf51MdCPctjqYFXS4HFA15qYL
	ws1zIFCj26bYPu868Fdhx2q8pD7qOj7tk8RoqPxf+HFq/Yg6Q+30BmytVEBqwQ3NHySpRv
	ENZnKChzjQ382gY7+YIaWJ/k043la1DNMvIHPCVp/Y0WCqcK9MY8rMxN9O7lHA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of tomasz@bojanowski.me designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=tomasz@bojanowski.me
From: Tomasz Bojanowski <tomasz@bojanowski.me>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Cc: Mathias Nyman <mathias.nyman@linux.intel.com>,
	Alan Stern <stern@rowland.harvard.edu>
Subject: usb: port: peering by location fails for all ports of an onboard hub (MSI MS-7E61)
Date: Tue,  8 Dec 2026 23:56:21 +0100
Message-ID: <20261208225636.12452-1-tomasz@bojanowski.me>
X-Mailer: git-send-email 2.56.1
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
X-Rspamd-Queue-Id: 4jkZ8k6StczMlYy

Hi,

On an MSI MAG B850M MORTAR WIFI (MS-7E61, BIOS 1.A6A 11/18/2026) with
Fedora's 7.3.8-300.fc45 kernel (the peering code is the same in
v7.4-rc5 and usb-next), every boot logs "usb: port power management
may be unreliable". With usbcore.dyndbg=+p the cause is eight
"failed to peer ... by location" failures, one for each port of the
onboard Genesys hub (05e3:0610 / 05e3:0620) behind port 5 of the
usb1/usb2 root hubs. Nothing else fails to peer.

Cause

The DSDT has ACPI nodes for the hub's downstream ports (POTA.HSS1-4
for the USB 2 side, POT5.SSS1-4 for the SuperSpeed side). Each has
its own _PLD, and all eight carry the same GroupToken/GroupPosition
(1/6) as POTA and POT5, the root hub ports the hub is attached to.
All ten ports therefore get location 0x80000106. match_location()
then matches each hub port against the root hub port on the peer
bus, which is already peered, and link_peers() returns -EBUSY.

The hub's ports are a row of four USB-A sockets on the rear panel.
Plugging in a USB 3 stick and a USB 2 device shows that 1-5-portN
and 2-5-portN share a socket (both sides seen for N = 1, 3 and 4;
for N = 2 the SuperSpeed side seen, the USB 2 side by elimination).

The _PLD data is not zeroed, only not unique. _UPC marks all eight
ports connectable and _PLD marks them user visible, so their
connect_type is "hotplug" and commit 69c63350e573 ("usb: port: Don't
try to peer unused USB ports based on location") does not apply to
them.

This is close to the case Alan raised in review of the RFT version
of that fix, an unused port whose location matches a port that is in
use and maybe already peered, except that here the ports are not
marked unused:
https://lore.kernel.org/r/1075b61e-d380-8e45-61e2-33d181444594@linux.intel.com

Impact

On this machine I see no effect other than the warning and the
missing "peer" links on the eight hub ports. usb_port_block_power_off
is global, but it only matters for a port whose pm_qos_no_power_off
has been cleared; here that attribute is exposed only for the eight
hub ports and is at its default of 1, so the block would only show
if someone cleared it there or on an external hub with per-port
power switching.

History

The warning is in every boot log I still have that covers USB
probing: 231 boots, 2026-09-26 to 2026-12-08, Fedora kernels 7.2.7 to
7.3.8, BIOS 1.A68 (09/07/2026) and 1.A6A. I have no older logs, so
I cannot say whether peering ever worked here. The dyndbg output
below is from one boot on 1.A6A. I have not booted a mainline
kernel.

Question

Should this stay a firmware-only problem, or should the kernel
tolerate a location shared by more than two ports (here the eight
hub ports and the two root hub ports they hang off)? I will also
report the _PLD values to MSI. I can test patches on this board or
collect more data.

Data

dmesg with usbcore.dyndbg=+p (root hub pairs of the other
controllers peer fine and are left out):

[    3.646723] hub 1-0:1.0: 12 ports detected
[    3.649175] hub 2-0:1.0: 5 ports detected
[    3.649339] usb usb2-port1: peered to usb1-port1
[    3.649496] usb usb2-port2: peered to usb1-port2
[    3.649651] usb usb2-port3: peered to usb1-port3
[    3.649805] usb usb2-port4: peered to usb1-port4
[    3.649961] usb usb2-port5: peered to usb1-port5
[    4.179334] hub 1-5:1.0: 4 ports detected
[    4.196775] usb: failed to peer 1-5-port1 and usb2-port5 by location (1-5-port1:none) (usb2-port5:usb1-port5)
[    4.196777] usb 1-5-port1: failed to peer to usb2-port5 (-16)
[    4.196779] usb: port power management may be unreliable
[    4.197026] usb: failed to peer 1-5-port2 and usb2-port5 by location (1-5-port2:none) (usb2-port5:usb1-port5)
[    4.197027] usb 1-5-port2: failed to peer to usb2-port5 (-16)
[    4.197267] usb: failed to peer 1-5-port3 and usb2-port5 by location (1-5-port3:none) (usb2-port5:usb1-port5)
[    4.197268] usb 1-5-port3: failed to peer to usb2-port5 (-16)
[    4.197509] usb: failed to peer 1-5-port4 and usb2-port5 by location (1-5-port4:none) (usb2-port5:usb1-port5)
[    4.197510] usb 1-5-port4: failed to peer to usb2-port5 (-16)
[    4.282670] hub 2-5:1.0: 4 ports detected
[    4.283191] usb: failed to peer 2-5-port1 and usb1-port5 by location (2-5-port1:none) (usb1-port5:usb2-port5)
[    4.283193] usb 2-5-port1: failed to peer to usb1-port5 (-16)
[    4.283412] usb: failed to peer 2-5-port2 and usb1-port5 by location (2-5-port2:none) (usb1-port5:usb2-port5)
[    4.283413] usb 2-5-port2: failed to peer to usb1-port5 (-16)
[    4.283617] usb: failed to peer 2-5-port3 and usb1-port5 by location (2-5-port3:none) (usb1-port5:usb2-port5)
[    4.283618] usb 2-5-port3: failed to peer to usb1-port5 (-16)
[    4.283820] usb: failed to peer 2-5-port4 and usb1-port5 by location (2-5-port4:none) (usb1-port5:usb2-port5)
[    4.283821] usb 2-5-port4: failed to peer to usb1-port5 (-16)

_PLD/_UPC from the DSDT, under \_SB.PCI0.GPP7.UP00.DP60.XH00.RHUB
(location as computed in usb_acpi_get_connect_type(); it matches
the sysfs "location" attribute of each port):

node       port        Token  Pos  Visible  Connectable  location
POT5       usb2-port5  1      6    1        0xFF         0x80000106
POTA       usb1-port5  1      6    1        0xFF         0x80000106
POTA.HSS1  1-5-port1   1      6    1        0xFF         0x80000106
POT5.SSS1  2-5-port1   1      6    1        0xFF         0x80000106

HSS2-4 and SSS2-4 are the same apart from _ADR. The other root hub
ports have unique positions (POT1/POT6 = 1, POT2/POT7 = 3,
POT3/POT8 = 4, POT4/POT9 = 5). One of the hub port nodes (M600 and
M601 are the AMD CPM helpers that build the _UPC and _PLD packages;
the third argument of M601 is GroupToken << 8 | GroupPosition):

Device (POTA)
{
    Name (_ADR, 0x0A)  // _ADR: Address
    [...]
    Device (HSS1)
    {
        Name (_ADR, One)  // _ADR: Address
        Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
        {
            Return (M600 (One, 0x03))
        }

        Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
        {
            Return (M601 (One, One, 0x0106, One, 0x25, Zero))
        }
    }

    [...]
}

lsusb -t, buses 1 and 2 (one line per device):

/:  Bus 001.Port 001: Dev 001, Class=root_hub, Driver=xhci_hcd/12p, 480M
    |__ Port 005: Dev 002, If 0, Class=Hub, Driver=hub/4p, 480M
        |__ Port 001: Dev 004, If 0, Class=Human Interface Device, Driver=usbhid, 12M
    |__ Port 010: Dev 003, If 0, Class=Human Interface Device, Driver=usbhid, 12M
    |__ Port 011: Dev 005, If 0, Class=Wireless, Driver=btusb, 12M
    |__ Port 012: Dev 006, If 0, Class=Audio, Driver=snd-usb-audio, 480M
/:  Bus 002.Port 001: Dev 001, Class=root_hub, Driver=xhci_hcd/5p, 20000M/x2
    |__ Port 005: Dev 002, If 0, Class=Hub, Driver=hub/4p, 5000M

The full acpidump and the full dmesg from this boot (with serial
numbers and the MAC address masked) are available on request,
inline, as attachments or in bugzilla, whichever you prefer.

Tomasz Bojanowski
