Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797586636;
	b=SWig0ocLBzFkk91kEJImF8v7+oX/lJUntH+47liWr2oNhUUbZwM14GnLtJ67svee0O4q
	 a6pXfXoMjFT/xTeGjIveMOFuR9p7tmMwEynZ7LmJ+p+SE+bXm4xFC92Iy1YwaLv0PE4Tn
	 DcBfEUcO7kPaziMIaI/6rkvrGGF07uVZhH+Ozgblq1GVyNVPpukxWjsbEo8axe7tkPXeo
	 Q564dtu4yx1dPtIrCBiWPkz78UoPp1ynx4g4/1IVWrnRBMXWBpkcbB12YOCjIP/qsAqOw
	 3z9V9DX9v10fcUlsaLTFZLIG/JzNFSBcmrrd3x73ZebjnY9kMAengF8H/ziq104dVtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586636;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=p3ubgIriOlmkMqh7TaHKf/ipySF3xlzH1iAjWbqWrfo=;
	b=QTiCa44CDsteWSKhOSavvtQkNCxehHupnmhuh0zotzhCX5EXS3XKR2GqOVEkLQMPKkYC
	 va4sIrK7p2B7qrFjpgSRNnpkzxX2Y38SaMtV9EJJWxt/L2wW+ni8g/iDcoxFpCFT8lAQq
	 qo3glEzR0VQScUP+x0PRQmFicFSytpSFWJXWKU5JNO/P5rdN5r40iuwzT0jZO7bIMVLLS
	 CVc2x7rJgdQSZLQX/EfO6qrOLpCdRAWPxQU5MVCjZ5/XnYJAclSIEHvjOrTnWwNwTO/ft
	 JzQwOgAE2Ne+3WIzE64TbZf8mkbqd/WYIYZBPIgbtRXo5t7XTGB0dLc+VRa686tUsJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBZPcy4Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56730606A688;
	Fri, 18 Dec 2026 09:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBZPcy4Q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797586636;
	b=ZkNqXH9Wb2aX7NrZDwIZl2e59xSzQr8IyPq98QcEbPnJnJZNa2LbcKckxCUo/1fFDnW6
	 nG+WR0B55F/4rIoW4lNTZl24HXwYC1AjphRRMqMk98BFLRv8cA+cbGc8djLRzsvbC4eZ0
	 e0lGQk/SGaJLrecps6zrqX8aSzK+4Odr3N6e3TaraIPDK8/3JCwrJ2Ce2YHHXvlQKxZnL
	 z5ILKRjjcxEEppWXC1hSWNtSZW/PSV1xcYNbAZQZRHYGpZWyW4rsYVneXL7x8X7Qj7X3i
	 IfOCHUTbDgK0u/7nlr96mlfUxMPsu70kvqxXfIwh/rM3ClBEGEqrWKBX/GFxREbjnTA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797586636;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=p3ubgIriOlmkMqh7TaHKf/ipySF3xlzH1iAjWbqWrfo=;
	b=HMx/O5AC5CSvGs2/abXGJSFB9S1RIbLhJRvh9prwHNpzbdD67InVCnTA4lH8DIKhjxy+
	 r8Gtta9HOmThozEsgezRjVT6ah4Kv2oQzaq/Ad2+1ipPHfrk5gfEfOF8r40iVmvetlR7t
	 m1zURzheBVkT4xM0CGyWRXZiqNdUr5jPwjR4uB5D7xU7HzZXQpvHwEhUK9zvgrSH5XOUd
	 DuGyor6jyIlrWIx9zM8zwIgbHo46lqvjgvyQGljPjP496lS0jfuyFNn6CWvSkczCpwkdw
	 ZNShIffkYj0eAaekOsmmzjxJ/ZOIV5Wjqv2mXk0/OZBXZX3VYkE8cppPlwN88AN5twQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C53F91F000DC;
	Fri, 18 Dec 2026 09:37:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797586636;
	bh=p3ubgIriOlmkMqh7TaHKf/ipySF3xlzH1iAjWbqWrfo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FBZPcy4Q9DEJjWs/yiFsW9RrdxAScJpdDNBistIBBMzyp0EHYfvWnyyzfkN77R3eU
	 wM3JHepGQvRpAwTIpSKrq7hARp4JPq4Ar/sRLDWwXgfnJ6O/WvQ1dKpYsNP+l8U0T0
	 +AfVUp+aX614auhgg18vDv1UtCtWryO1P6kNN9HJmVgd3lAOxxogpY9u/vnm1qHALY
	 wZNT5hJmEcqa+5ZqvtVBjrDB/vKTxDwfOE8o2hT8x1rsagSMMIzwbpxFHq12ZBhqCV
	 OjGrUTXujioHrRXO9y+iNPQgZfQJaHIm0ptVSs+I0T9nPaGsC2LtS9H0bhEXnI9Lxe
	 ZBv8+Hg8ET8Vg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 53EBF54DE1;
	Fri, 18 Dec 2026 09:37:14 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Fri, 18 Dec 2026 04:37:15 -0500
Subject: [PATCH mt76 3/3] wifi: mt76: mt792x: reset the USB device when an
 MCU command gets -EPROTO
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
Message-Id: <20261218-b4-disp-1d164c1d-v1-3-3e4a4e9c9e3a@proton.me>
References: <20261218-b4-disp-1d164c1d-v1-0-3e4a4e9c9e3a@proton.me>
In-Reply-To: <20261218-b4-disp-1d164c1d-v1-0-3e4a4e9c9e3a@proton.me>
To: Ryder Lee <ryder.lee@mediatek.com>, Felix Fietkau <nbd@nbd.name>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: linux-kernel@vger.kernel.org, Sean Wang <sean.wang@mediatek.com>, 
 WangYuli <wangyuli@uniontech.com>, linux-usb@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-mediatek@lists.infradead.org, Shayne Chen <shayne.chen@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, linux-wireless@vger.kernel.org, 
 Xu Rao <raoxu@uniontech.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797586632; l=8682;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=+YKPml1XydqcKFxH1wRXoyMTiZta2n8r6AUFbb1CWx0=;
 b=cLUFwYBY9J5mRRamie2ZpXItQkdWi1K5CxM5PEIDOVbDPD2jCphydF/wwvpmXoPDI+mmh/ept
 a/vNhKx/8JPA9zTRdwn9yP3kUVoG84/lY+VcNk/Me4weynQxNcAWRoi
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

When the bulk transfer of an MCU command fails, the command returns
the error without waiting for an answer. So if the endpoint keeps
failing with -EPROTO, no command times out and no chip reset is
queued: every command fails at once for as long as the driver stays
bound. A chip reset would send its own commands over the same
endpoint.

Handle -EPROTO on the bulk transfer of a command as a hung bus and
queue a USB reset. One error is enough: the command is not tried
again. The firmware download goes through the same function, on
another endpoint, and is handled the same way.

Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
Test setup as in the cover letter. "Before" is the mt76 tree at
5b05cc15b1f4; "after" is that tree with the series and the two fixes
it needs. The modified dummy_hcd fails every transfer on the command
OUT endpoint with -EPROTO until the port is reset; the MT7921U model
stays attached. One MCU command every 5 s (the hwmon temperature
read):

  before:  6 of 6 commands return -71 in about 10 ms each, with no
           "Message ... timeout" line. No USB reset. A chip reset
           through debugfs fails its 10 tries ("chip reset failed")
           (-)
  after:   the first failed command gives "USB transport access failed
           (-71), queueing device reset", and the port is reset 0.2 s
           later. A new interface is there 0.7 s after the error, and
           the commands that follow work

A test build of "after" without the new call in
mt7921u_mcu_send_message() gives the "before" result (-).

The same on the MT7925U model: before, 7 of 7 commands return -71 and
nothing resets (-); after, the port is reset 0.2 s after the first
failed command, a new interface is there 0.9 s after it, and the
commands work again.

The firmware download goes through the same function, on its own
endpoint. With that endpoint failing since before the probe, on
mt7921u:

  before:  the init work fails its 10 tries with -71 ("hardware init
           failed"). The device stays bound with no interface (-)
  after:   the first try queues the reset, and the init work still
           ends with "hardware init failed". The reset comes 10.4 s
           after the bind (1/3's wait), the next probe loads the
           firmware, and the interface is there 11.4 s after the plug

On mt7925u, with the init fix named in the cover letter: the same
("hardware init failed", the reset 10.4 s after the bind, the
interface 11.7 s after the plug). Without that fix the init work
continues after the error and reaches the WARNING in wiphy_register()
and "register device failed".

If the error comes back after every probe, 1/3 stops the resets after
three; its notes have those runs.

Why only -EPROTO: it is what xHCI, EHCI and dwc2 report when a
transfer fails on the bus after their own retries. It is also the only
error these runs inject. Other errors from this transfer, such as
-ETIMEDOUT after the 1 s limit, -EPIPE or -EILSEQ, are returned as
before, with no reset.

One -EPROTO is enough: the command is not sent again. The USB reset
also resets the Bluetooth function of the device. By inspection, not
run: a command in flight at an unplug can take this path too, if the
host controller ends it with -EPROTO. The disconnect then cancels the
reset, or the reset fails because the device is gone. Whether a real
adapter can get one -EPROTO on this endpoint and then work again was
not tested.

On real hardware this error has been seen twice, each time when a
test provoked it. This patch was not in the driver either time. The
second time, the driver had an earlier version of 2/3. That version
handles -EPROTO only on vendor requests.

On an MT7921AU, a test module reset the host side of the command
endpoint (usb_reset_endpoint()). All 143 transfers on that endpoint
then completed with -71. For 127 s the driver was left alone: 44
commands failed, with no kernel line and no reset. Then a chip reset
through debugfs failed its 10 tries ("chip reset failed"). A USB
reset removed the -71, and the link came back.

On another MT7921AU, through QEMU USB passthrough, I sent a
clear-halt of the command endpoint from the guest. Then I started a
chip reset through debugfs. The chip reset sent 10 commands on that
endpoint, and all of them completed with -71. The part of the usbmon
trace that I kept has times for six of them: the first took 64 ms, the
next five took about 7 ms each. The chip reset ended in "chip reset
failed". Then an injected -EPROTO on a vendor request made the earlier
version of 2/3 queue a USB reset. After that reset the commands timed
out; none failed with -71. I cannot tell whether the -71 came from the
device, from the host controller or from QEMU's handling of the
clear-halt. The chip's firmware was already failing to start before
the clear-halt, and it still did not start after the USB reset. So the
-71 is not the reason the firmware did not start.

No kernel report in the runs on the models except the WARNING
in wiphy_register() named above; no lockdep report in those not
marked (-).
---
 drivers/net/wireless/mediatek/mt76/mt7921/usb.c |  8 ++++++++
 drivers/net/wireless/mediatek/mt76/mt7925/usb.c |  8 ++++++++
 drivers/net/wireless/mediatek/mt76/mt792x.h     |  1 +
 drivers/net/wireless/mediatek/mt76/mt792x_usb.c | 10 +++++++---
 4 files changed, 24 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/usb.c b/drivers/net/wireless/mediatek/mt76/mt7921/usb.c
index eb1038925ee5..d507b86ac048 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/usb.c
@@ -59,6 +59,14 @@ mt7921u_mcu_send_message(struct mt76_dev *mdev, struct sk_buff *skb,
 			     1000, ep);
 	dev_kfree_skb(skb);
 
+	/* No command times out on this error, so no chip reset starts, and
+	 * a chip reset would send its commands over this endpoint too. Ask for
+	 * a USB reset, but not again from a command that was in flight when
+	 * the bus was marked hung.
+	 */
+	if (ret == -EPROTO && !atomic_read(&dev->mt76.bus_hung))
+		mt792xu_bus_error(dev, ret);
+
 	return ret;
 }
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/usb.c b/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
index f1dffb5dddac..7ae8668e3b37 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
@@ -50,6 +50,14 @@ mt7925u_mcu_send_message(struct mt76_dev *mdev, struct sk_buff *skb,
 			     1000, ep);
 	dev_kfree_skb(skb);
 
+	/* No command times out on this error, so no chip reset starts, and
+	 * a chip reset would send its commands over this endpoint too. Ask for
+	 * a USB reset, but not again from a command that was in flight when
+	 * the bus was marked hung.
+	 */
+	if (ret == -EPROTO && !atomic_read(&dev->mt76.bus_hung))
+		mt792xu_bus_error(dev, ret);
+
 	return ret;
 }
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x.h b/drivers/net/wireless/mediatek/mt76/mt792x.h
index ba1489431119..5291f66ee77f 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x.h
+++ b/drivers/net/wireless/mediatek/mt76/mt792x.h
@@ -883,6 +883,7 @@ int mt792xu_wfsys_reset(struct mt792x_dev *dev);
 int mt792xu_init_reset(struct mt792x_dev *dev);
 void mt792xu_reset_work_init(struct mt792x_dev *dev);
 void mt792xu_reset_work_cleanup(struct mt792x_dev *dev);
+void mt792xu_bus_error(struct mt792x_dev *dev, int err);
 int mt792xu_check_bus(struct mt792x_dev *dev);
 int mt792xu_reset_on_bus_error(struct mt792x_dev *dev);
 u32 mt792xu_rr(struct mt76_dev *dev, u32 addr);
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c b/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
index 7997cd4655ee..8361448e48f2 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
@@ -272,13 +272,17 @@ static void mt792xu_set_bus_hung(struct mt792x_dev *dev)
 	WRITE_ONCE(dev->mt76.bus, &mt792xu_bus_hung_ops);
 }
 
-static void mt792xu_ctrl_timeout(struct mt76_dev *mdev, int err)
+void mt792xu_bus_error(struct mt792x_dev *dev, int err)
 {
-	struct mt792x_dev *dev = container_of(mdev, struct mt792x_dev, mt76);
-
 	mt792xu_set_bus_hung(dev);
 	mt792xu_queue_usb_reset(dev, err);
 }
+EXPORT_SYMBOL_GPL(mt792xu_bus_error);
+
+static void mt792xu_ctrl_timeout(struct mt76_dev *mdev, int err)
+{
+	mt792xu_bus_error(container_of(mdev, struct mt792x_dev, mt76), err);
+}
 
 void mt792xu_reset_work_init(struct mt792x_dev *dev)
 {

-- 
2.56.1


