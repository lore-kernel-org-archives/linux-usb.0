Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797362526;
	b=FXGTIxODEnF+LVtnfySU3z+0vKFT85FzD1WszdomDI1UzZe1qttNSsBzQLcS55P/lVfv
	 PGnEFzIficiy3N1j+zkY73dZjZClfFU2NchGM2DE8GPGxn6lTNQ3dh92+/IgsmrJEUNuC
	 jj0RHw2a/DsFmaoCkC28nSpIFJ/ppmpP7QVOM8TegVui5F2vj7fvnkpXWk6paYrBKqkvY
	 n7AWcItR94ltktMAh0ZVq3HxSVnqUt7F/FDy0IbciqBox8DynNNNVLekAu/nu8Xywf2S0
	 FEtQ2iQRcDKhTybmo6liqGeW/IihZ14Sb9/DLi6TQcM5rxy4rSeuaZFHVf9Lgcv6C0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362526;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=JAsIRM/MnMc/Ji0NZiZEFJsohfX0C1lSS1T41YGZW8E=;
	b=Ljv+/1/co69jK6/XK13yxhkX7W1UHi0jPx9dQWrX4FEfNQYfwa00Gg+wbAXvEqhj0sQ2
	 4D82vd0zjyBoK8L2JrK8gm+IXJSx+cRKJVTnYl118EZsRkEbgrMjUDi0SoBcaIhF+6wUW
	 O7dfOlj0RZcTp522T3RZ7zs/xEihU86oMwCbdfBjY1onLn0qvc4Wdv0iWhyV5lfn6pisC
	 hiLhoGPOXXUtLdJ6CuVkqcmaG9ezXRqf/yylYsUSyJrtRHe0cZIkvEp5CsfhA9L3/COkO
	 EslajNyBKtmamec0n9GwtBXzSc3ja1ufhYva3SmYd7IuLxyhduxkDzz/k11Mz5Whgcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dm++1jvf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD99606A31D;
	Tue, 15 Dec 2026 19:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dm++1jvf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797362526;
	b=xsRC/YFPP+IfebFdQ1vQe+cD6jqzMcKulxdbMOpd3xvO/WT0CNnUJlJXA/rzKmfJCQdA
	 sm0dR0jCLEAEJBMNCrSPy68Xkf8Q77ulFczPHBjGaETjf2HrSUosomuSBX9ST97msPQg0
	 H8p7/OCsUulSW08uW9SooSoxplhuTSzoD864gYd/fqnD0LwtoOJSUPLbQFvdnombAlUcz
	 cE7AU82IbxYxt9UYfvugoI4Dt/yH9OevTIaoBKhxvDQ9rJpPFejozXM1HPDb88mkVe+gk
	 3sjxopfPsVeVvv7XJj+WkMKAQu4UZu/2Rh+wcbOfVU66ExfMrBaTRmu/SEwqEglylBA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797362526;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=JAsIRM/MnMc/Ji0NZiZEFJsohfX0C1lSS1T41YGZW8E=;
	b=ieCNcWB7YD+UIV7Cg9qSsyLLjDo42k1hWjYBS83CtH15ace428ohU1TAvKDXHZveK1Nl
	 FhMXR6sKT0BYhR9Ov1iQF1lZ0Ynq0kNq6iwfLA0f2yBL6TJnAhnv790Di3NHPLWpEZJNA
	 VkoShWa/XCR7Int6PnQbuguR7+QfPVLG4Nt60oa3vZU9NwsywimoB/ypY00N03LLdFimI
	 2CD/ciXy6SFCNU5nG0/6OHAdzbAUUG9g+Iq23k5wacj6KZrHB99ORg1+GaI5mpm61ZRxZ
	 vdiVXswPbTo/qIbsV/5waeAG3OvBErsh1VV4VMW+8lsVdMPpMgManMqaJ7Oe9zzIEsQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 91D2C1F00936;
	Tue, 15 Dec 2026 19:22:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362526;
	bh=JAsIRM/MnMc/Ji0NZiZEFJsohfX0C1lSS1T41YGZW8E=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=dm++1jvfCXBnUNFvKHryUmw6lJVwUTbfIUAYYRFbrvsVCH8duE6i5dDrnESFD0ido
	 vJQ7XEpsKfgylt0sAOMEmrJx9E+Kmm9vP49EYb0beEvXituwownEKE8/1PslQFTJGu
	 RSf9+aDWRBCN96yFAZD5i2yDFTZU6EF/BtMc+ElfFQGzHBBE90NuUHLDdvVMEYWLke
	 bfhf5FiVEnInppFeTvD8CkyQmfykh5MhxZfanu2Ymi26M9pZuXHJFidVJvc+76NDj7
	 TVWRKhAcwvRGIqwZXTU56l8UEWoBkJw4QkJ9Aq9f+jwX6Vb4pbeCE8MzfqGBBtrfyB
	 Pr1YtPI330Psg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1F3AA5430F;
	Tue, 15 Dec 2026 19:22:05 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Subject: [PATCH v2 0/4] Fix the USB hub description on Kobol Helios64
Date: Tue, 15 Dec 2026 19:21:58 +0000
Message-Id: <20261215-h64-usb-fault-leds-v2-0-2ec9f8eb7b14@iav.lv>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ6CMBBFr0Jm7ZhSoIIr72FYtHQqkxAgLTQa0
 rtbOYDL95L//gGBPFOAe3GAp8iBlzmDvBQwjHp+EbLNDFJIVUpR4ahq3INBp/dpw4lsQGqsoba
 yXddoyMPVk+P3GX32mUcO2+I/50csf/ZvLpYosLXSOWXUcKvlg3W8ThH6lNIXy2BAB7EAAAA=
X-Change-ID: 20261203-h64-usb-fault-leds-e5dbe83d995a
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Anand Moon <linux.amoon@gmail.com>
Cc: Dennis Gilmore <dgilmore@redhat.com>, devicetree@vger.kernel.org, 
 linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Icenowy Zheng <uwu@icenowy.me>, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1954; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=QW2IoFKyhCSo0l9fLV5nRkyyRobnr+Bqc+VIhhGdz9I=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNmKk6Nq39g8e6/ibfqw/uPlXL7lFxtKZz7xSuHRqLpmk
 N7HJvWlo5SFQYyLQVZMkWXCIY1bGUuu/vX3MH8AM4eVCWQIAxenAExEYg3DP7OevE9Xbl+1X7vG
 9rxMotJ05Yfe9+8zrfmXsnxf8YOmo9mMDJNtns98X/qGv9DXYpkvv8UGvahFj9rSLRxFPqq/vbu
 WlQcA
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv

The Helios64 board file gives the USB 2.0 half of the VL815 hub the ID
of its SuperSpeed half, describes the RTL8156 adapter under the USB 2.0
half only, and describes the USB-A connectors as child nodes, which the
USB core has taken for hard-wired devices since v6.9.

Patch 1 adds VL815 to the vl817 binding, patch 2 limits the port numbers
of VL815 and VL817 to four. Patches 1 and 2 are for the USB tree, 3 and
4 for Rockchip. Patch 3 needs patch 1 and a632f93f0fc9 ("dt-bindings:
usb: vialab,vl817: derive subnodes from usb-hub.yaml") for dtbs_check
only, so the series is based on next-20261215. VL815 gets no
onboard_usb_dev entry: the board has no reset GPIO and keeps the hub
supply on. Patch 4 is independent.

Tested on Helios64 with v7.4-rc5: both hubs and the adapter get their
nodes, ports 1-3 of both hubs report hotplug, port 4 hard-wired, and the
fault LED blinks on panic.

---
Changes in v2:
- Drop "Use usb-hub.yaml": a632f93f0fc9 already switches the binding
  to usb-hub.yaml. Keep its port number limit as the new patch 2 and
  drop its peer-hub cleanup.
- Rebase onto next-20261215.
- Collect Rob's Acked-by on the VL815 patch (was 2/4, now 1/4).
- Link to v1: https://lore.kernel.org/r/20261203-h64-usb-fault-leds-v1-0-8d2ff6b6c742@iav.lv

---
Igor Velkov (4):
      dt-bindings: usb: vialab,vl817: Add VL815
      dt-bindings: usb: vialab,vl817: Limit the port numbers to four
      arm64: dts: rockchip: Fix the USB hub description on Kobol Helios64
      arm64: dts: rockchip: Make the fault LED the panic indicator on Kobol Helios64

 .../devicetree/bindings/usb/vialab,vl817.yaml      |  16 +-
 .../boot/dts/rockchip/rk3399-kobol-helios64.dts    | 172 +++++++++++++++++++--
 2 files changed, 176 insertions(+), 12 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261203-h64-usb-fault-leds-e5dbe83d995a

Best regards,
-- 
Igor Velkov <iav@iav.lv>


