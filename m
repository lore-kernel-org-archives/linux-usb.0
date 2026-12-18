Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797627913;
	b=XwBXdMNL7+bf7uPk98koKw82dXMM6gIBAyoIfaLSDpiCwFVSsDjgHXaejt58Dbw743jb
	 aU8AuA2mwts8UQ3yvu24jNa7u6FMt52hu2peu9gpebT6E0GrCs8MuavgYVDlNUHq688l8
	 1RJq/hv29Q1grg9Z4c3A52LXUT5jyGWbvZKZpZDr74bRn94ydZxZLJ/gFGuiamQYUxoK0
	 flze76VG6QRmQgqPDMQytg6SakmF0IeyToTA78c9qbGZfXvM9ozN8tS/sx+IYUNFGAOOn
	 TlKV9+XuIcWjzqnPKqdmPXdBoz+YukI9XnX9Wo6wTxMPg8doqh34rBiY8KaqrbTDeJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627913;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=XhRCXtXhLkeRP1LRFypPZK1dM4UeXVxnS8E0g7O4Fgo=;
	b=IDUary8ayT5CjB1O9G+bFXzIs1yWfCYtQrC73uEP5jg+mNCjN0x2H+PXtt7goPmEoEVU
	 TBDQpERZh9G5zBoKAWkS/eQCVMxNB9kNhrri5pfQKOy2DpUdzxoP2blpGNLplWHHgZ/mc
	 WqXpiytJ/Z9tGZv1aYaYPCyfZkPVgO+Pt29ZKA3Aex3zZaOpPLn9T1VKJWWW3uTd8U5Ar
	 rSthqS0e11U7loLcmK1wW0W6xnp9P935c1WI9UYLnaXKO4z8MVI89tCl3BGXHg6BkPUoK
	 Gdz0h98t5+VQbPJzof/Oe5KbxjNDLWd5NdjHKQ+SfxEkKJxQwhKRMqCDEiZdpqF8gaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCalzfkG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D8C4606A32D;
	Fri, 18 Dec 2026 21:05:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCalzfkG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797627913;
	b=x3oaGWoHwI+oQz/jtt3MkXLI7x+sQ+mQhLzv+Rp+OKEXcyE0vtfgNfmIDOxApuagsdyV
	 JfUXOWciX36NCiFOTETavsNoRsEH/imrq/fuypGot+uNnmS2mlkG0DxYtrTp8FMa5xbjr
	 aqtVsWwFytkDqxFps6bBtVQQphAqp5FwYA7xOtoNS8THy2fmnsJDhiAuBqvZDX7LsGR9h
	 3bKiskT6rWUV4PioTMoHVB7pMDh+st1l3QPvphbRbcFryGtve3kcfdSTh7VMFBVMQQsow
	 k6oTI8f8prKH3gD5a3RypBoxfpwsqFkd59apSDCSyOxg8ZVwzMJmrAsGI8arOv95HOA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797627913;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=XhRCXtXhLkeRP1LRFypPZK1dM4UeXVxnS8E0g7O4Fgo=;
	b=SiE4TB5hxZ2H1dX6eWlZsez/DRkWxMMOaETVCDU5ee4UuPush7YLzBh+H7uZc1pufUSE
	 9/xyjtaaT6C+IUh19rqP5FIQXgDyWX7OuE8J8Z7O95oERPOpY8V7jhqN/7QvOAcKivRCh
	 ftuJNVTEWgDLEqoB/dcz7TrIADr0Ho5izIkD2Uhd50fe5DsFzopGQsqoZ5lK5ZSSojfE1
	 fRRfykusBUHquI/W1aANKO8TZm6svA0/SKzC53jvQrgyXLOkzMlbM8tnZ0eV55YKrAR1i
	 GdEcwk5oXdq+h3H/sJtYBwJPAritB6PwrG+DuAG7BDMQRNzizgEdzy0MR0H9Xz8wOQg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 517EB1F000DA;
	Fri, 18 Dec 2026 21:05:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797627913;
	bh=XhRCXtXhLkeRP1LRFypPZK1dM4UeXVxnS8E0g7O4Fgo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=eCalzfkGZsLC7Q6gjHsYx9USemQM/yqXZwUFHiPvO21DGQ4AHLPfO+ARHVfGSq3cK
	 Yl1pZIW7FabbpzvQcJA2RH4TOUC9ex5WuP7UvIxpyVbLqTvVBl+ScqMqGeG4SSg65/
	 RXvpvJ2tFI9cCfq8wYZAViOfG/Q0lFqng8K4xz7CJd1aEA+6ivh0bhPOP6cBTeIZJN
	 GsggbTwx5JobNCgLcIrBxHiLKsPbpNiYbfjIfhnUoM3nCSPwJ1VHAa5kD6Cht3s+5P
	 sa5zeVN536s02F1/GEedH8/z9RJ5Vp/CsvVVT0rLzaoPeqGc6EEJ/87LaY1MIPBVqC
	 fTFWn0XQC6EIQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8EDE8554DC;
	Fri, 18 Dec 2026 21:05:11 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Subject: [PATCH mt76 v2 0/3] wifi: mt76: mt792x: limit USB resets, reset on
 -EPROTO
Date: Fri, 18 Dec 2026 16:05:10 -0500
Message-Id: <20261218-b4-disp-a80ea67b-v2-0-1153167fdeba@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNywrCMBREf6XctVeamEctIv6HdJGkV43Qh0kUo
 fTfTX2sXM4wc84EkYKnCHUxQaCHj37oc+CrAtzF9GdC3+YMvOSKcVahFdj6OKKpSjJKW+RCGyY
 q0W65hnwbA5388408Qpe0gubTxru9kksL7bsLdLtnY/qNKUbzNtbF7k+44Va77MIHQ4bcSamkE
 i3p8jCGIQ39uqP9ArYmErqh63yqC2lL6RyTlp0ENPP8AjAZ5k7xAAAA
X-Change-ID: 20261218-b4-disp-a80ea67b-247a1484d927
To: Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Felix Fietkau <nbd@nbd.name>
Cc: linux-usb@vger.kernel.org, WangYuli <wangyuli@uniontech.com>, 
 Rong Yan <rong.yan@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
 Shayne Chen <shayne.chen@mediatek.com>, Deren Wu <deren.wu@mediatek.com>, 
 linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Xu Rao <raoxu@uniontech.com>, Hao Zhang <hao.zhang@mediatek.com>, 
 Nelson Yu <nelson.yu@mediatek.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797627910; l=7177;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=12fUjQGEm5rYGDgikW6Ee574qwNggOqKtDVdvHcfUhc=;
 b=ikq81KDJo9PNEjHbYxWekuij+NhVcd+zJwaehp2It0FZqo9mrVIq1j7K1L2kuUEBNqYrSP6Z8
 aUbNQri5AwXARiNw9iUV5VgQNpAYYQ4fZpqmnie8TJId9JkfISPoZuo
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me

In mt792x-usb, a control request that times out marks the bus hung and
queues a USB reset of the device. Nothing limits these resets. A device
that fails again after every probe is reset every time: 58 resets in
240 s on the MT7921U software model below, and they keep coming. Each
reset also resets the Bluetooth function of a combo device.

A transfer that fails with -EPROTO on a device that stays attached
gets no reset. A vendor request that fails this way marks the device
removed: no register access after that, and nothing resets it. An MCU
command that fails this way returns the error at once, and so does
every command after it while the endpoint keeps failing.

  1/3  limits the resets to three, each at least 1 s after its error
       and not before the device has been bound for 10 s (60 s before
       the third). At the next error it gives up, with no more resets:
       1 s later it prints one line and closes the interfaces, unless
       the device is gone or unbound by then. The count starts from
       zero at an error 10 minutes or more after the last reset
       request, and when mt792x-usb is unloaded. It also starts from
       zero when the USB core removes the device, unless a reset that
       the driver asked for is still to be counted, as after a failed
       reset.
  2/3  -EPROTO on a vendor request marks the bus hung and queues the
       reset.
  3/3  -EPROTO on an MCU command does the same.

The limit comes first: with 2/3 and 3/3 and no limit, a device whose
error comes back after every probe would be reset every time.

Outside a test, I have not seen -EPROTO on an mt792x device that stays
attached. In every run here the error is injected. On real adapters,
-EPROTO on the command endpoint showed up twice, each time after a
test changed the state of the endpoint from the host side (3/3's
notes). The case for 2/3 and 3/3 is what the driver does when the
error does happen: no register access, or no command that works, and
nothing in the driver recovers from it. Today the log has one line,
or none.

The series needs three fixes that are posted on their own, because it
makes the faults they fix easier to reach. 1/3 applies on top of the
first one:

  https://lore.kernel.org/all/20261218-b4-disp-32b7c47a-v1-1-2c556564de70@proton.me/
    wifi: mt76: mt792x: queue at most one USB reset per binding
    (2/3 and 3/3 add more ways to ask for a USB reset)
  https://lore.kernel.org/all/20261217-b4-disp-38642e5c-v1-1-b15c52eff956@proton.me/
    wifi: mt76: mt7925: fail the hardware init when it stops on a
    hung bus (2/3 and 3/3 give mt7925u two more ways to mark the bus
    hung during the init)
  https://lore.kernel.org/all/20261218-b4-disp-2d130fbf-v2-1-a7e077da80eb@proton.me/
    wifi: mt76: mt7921, mt7925: do not fail a scheduled scan stop
    (1/3 closes the interfaces when it gives up, on a hung bus)

Tested with software models of the MT7921U and the MT7925U (raw_gadget
on dummy_hcd), under KASAN and lockdep. The mt76 directory of the mt76
tree (github.com/nbd168/wireless, branch mt76) at 5b05cc15b1f4 is
built as modules for a 7.4-rc5 kernel from wireless-next at
cf8d283d5db6. A modified dummy_hcd fails chosen transfers with -EPROTO
while the model stays attached. W=1 and sparse print no compiler or
sparse warning for the mt76 directory, with or without the patches and
the three fixes. The "after" runs have the series and the three fixes,
the scheduled-scan fix in its v2:
  https://lore.kernel.org/all/20261218-b4-disp-2d130fbf-v2-0-a7e077da80eb@proton.me/
The 58 resets, and the "before" results marked (v1) in the notes, are
from v1's runs; some of those had no lockdep. Some runs add lab
delays, the same in the trees they compare, to make a narrow window
wide. An earlier version of 2/3 was also run on one MT7921AU through
QEMU USB passthrough, on the mt76 tree at b46b0a6506b6, without
lockdep (2/3's notes).

Not tested: the series on a real adapter. A 32-bit kernel. WoWLAN.
btusb on a second interface of the device: a lab delay stands for its
disconnect.

mt76x0u, mt76x2u and mt7663u keep their handling of -EPROTO, and an RX
URB that completes with -EPROTO is still dropped. Since 15ef41b57982,
mt76x0u and mt76x2u also queue a USB reset at a control timeout, with
no limit, but only once their probe has loaded the firmware and
registered the device: a timeout in the probe queues none. mt7921u
and mt7925u load the firmware from the init work after the probe, and
a timeout there queues one. A fault that comes back after the probe
of an mt76x0u or mt76x2u device would still get a reset each time
(by reading). This series does not change those drivers: it was run
only on mt792x devices.

Changes in v2:
 - New fix above: the reset work no longer clears usb_reset_pending [3]
 - 1/3: both drivers' disconnects disable the reset work first [1]
 - 1/3: the give-up runs from the work 1 s after the error, and prints
   its line only for an attached device [1]
 - 1/3: every reset waits at least 1 s after its error; the "queueing
   device reset" line is printed when the reset is asked for
 - 1/3: no reset is asked for an unbinding interface or a gone device
 - 1/3: a reset that ends in a new enumeration is counted (v1's notes);
   an unplug before the reset unbinds the driver is not
 - 1/3: the probe error paths disable the reset work before they free
   the queues
 - 1/3: mt792xu_queue_usb_reset() calls might_sleep()
 - 2/3: code unchanged; notes say why the probe does not fail [2]
 - 3/3: mt792xu_reset_on_bus_error() calls mt792xu_bus_error() [3];
   comment on the bus_hung check reworded [3]; Fixes tags added
 - All: subjects shortened; 1/3's commit message rewritten and 3/3's
   extended; notes rewritten for the v2 behaviour
v1: https://lore.kernel.org/all/20261218-b4-disp-1d164c1d-v1-0-3e4a4e9c9e3a@proton.me/

[1] https://sashiko.dev/#/patchset/20261218-b4-disp-1d164c1d-v1-0-3e4a4e9c9e3a@proton.me?part=1
[2] https://sashiko.dev/#/patchset/20261218-b4-disp-1d164c1d-v1-0-3e4a4e9c9e3a@proton.me?part=2
[3] https://sashiko.dev/#/patchset/20261218-b4-disp-1d164c1d-v1-0-3e4a4e9c9e3a@proton.me?part=3

---
Bryam Vargas (3):
      wifi: mt76: mt792x: limit the USB device resets
      wifi: mt76: mt792x: reset on vendor request -EPROTO
      wifi: mt76: mt792x: reset on MCU command -EPROTO

 drivers/net/wireless/mediatek/mt76/mt76.h       |   1 +
 drivers/net/wireless/mediatek/mt76/mt7921/usb.c |  17 +-
 drivers/net/wireless/mediatek/mt76/mt7925/usb.c |  16 +-
 drivers/net/wireless/mediatek/mt76/mt792x.h     |   7 +-
 drivers/net/wireless/mediatek/mt76/mt792x_usb.c | 288 ++++++++++++++++++++++--
 drivers/net/wireless/mediatek/mt76/usb.c        |  13 ++
 6 files changed, 319 insertions(+), 23 deletions(-)
---
base-commit: 5b05cc15b1f4ca4dd7f0da47e94cc44f897455a5
change-id: 20261218-b4-disp-a80ea67b-247a1484d927
prerequisite-message-id: <20261218-b4-disp-32b7c47a-v1-1-2c556564de70@proton.me>
prerequisite-patch-id: 7c9a1c7e6697b1515aa00ce6c7ac97ed5d0ef633

Best regards,
--  
Bryam Vargas <hexlabsecurity@proton.me>


