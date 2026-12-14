Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.76.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797210829;
	b=L3MjoQrtKTB9VV5ID9spjByPe2yEPCI2u1ylxoz9NYklEGPSbsp9s3uLnOGCy/Ie0pJz
	 dR7K6zPM1NHfIjMC/xI3FJwYV1yUUYP4yZ/j51Q36X90pnh5V/bcMcg3Czcfp3snk48Yh
	 XeHJ9PPBpSg/sOyta9ArSpQgVIlvdktBVoNqwjtucDFe+VLIpr+lCQCoENLmm8+kto6yL
	 keCm7Bfp34jDSwztsbqUfsv2jpIsYquIikNFpcCvIopAhq7odY5WfDJfQlDIesg8Dlh1g
	 B5fW/8YjvvF0L+mocfP5AfPdDR5zDFPQmGzMKFaKy0GFfpsGdHifCqVIBCmnjQUzmug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797210829;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Tcvqft/J/sxlxLC4GfeqL6qy9BJbFVW+Kq/T9uObiWE=;
	b=xymT3MWAGlKkK6aZch9iNcNRHUfJgIOe0RMcbg0K5BtiNWKnbOeDyjCF2Ne77lYqwuaL
	 lfKZe92L+P7aS2t+9NWA61zQGKhobR+cfogawW/c7jPXfYgUaViElui5v1KBICDcCr7mn
	 CLYdiW/CvQeH0Wylw+AeBX0czfjAtFe4S/OMn+mQ70fqvasPzFhi4BsoJ4lsCtVAaN6HW
	 5rFDZidQaN50bwXhq35L1y32t4DmhKMTsLR0mZCdHrOqVNbnlre2FXJnNTjNqlua7+Beo
	 8pdQIO1ng6/PWGS+Tnw+oGdZMnQQI+9Hn+knEtJOjG8JPkU/qcCwkcw2st08JV92GDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seznam.cz;
	spf=pass smtp.mailfrom=seznam.cz;
	dkim=pass header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=TQ1yvJ8R;
	arc=none smtp.remote-ip=77.75.76.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.76.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00606606A31D;
	Mon, 14 Dec 2026 01:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00606606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seznam.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seznam.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=TQ1yvJ8R
Received: from email.seznam.cz
	by smtpc-mxd-6df5d499bc-tblkt
	(smtpc-mxd-6df5d499bc-tblkt [2a02:598:96:8a00::1200:70f])
	id 04578c05b421be550240bc58;
	Mon, 14 Dec 2026 02:13:15 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=seznam.cz; s=szn1;
	t=1797210795; bh=Tcvqft/J/sxlxLC4GfeqL6qy9BJbFVW+Kq/T9uObiWE=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	b=TQ1yvJ8R0Evv2wNxZyg0vsiUNP5MiBtET9feirrAIu93mlgcL3QN0Tn3rwVBXPFiV
	 /YgviMGWYyZZdTSzPlPYJ8R2JT/GTeJHqfR3qgiAda7lrFL1HH46H9xQdwT5XG8Pap
	 D4IsDyO57l/ZS3wWfFBtQxAGMgCjG+uzxaFe5XxDVZEHkag/xLCVKKLJcihxdd6Z7p
	 zG7OJH/gGPdWbYwva1PlewSiFXW1bH9iFzviR4KkY9AYGOoJRDAFspyeLrQ1peWMUE
	 Nu6UiyYzhNeQpu5/fw2av8ax0YuuO5V2ZbPnJmJIGIZbsmKWYkJkd/eCXRe6gECq2u
	 dt/zemjaDQhjw==
Received: from NETHERITE-LOPATA ([5.104.23.254])
	by smtpd-relay-d844dc688-9jx8f (szn-email-smtpd/2.1.8) with ESMTPA
	id 7ac62c06-7710-4f3e-928b-a1e46d389758;
	Mon, 14 Dec 2026 02:13:11 +0100
From: =?UTF-8?q?Tom=C3=A1=C5=A1=20Proch=C3=A1zka?= <tomas.prochazka1884@seznam.cz>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>,
	Michal Pecio <michal.pecio@gmail.com>,
	Nikhil Solanke <nikhilsolanke5@gmail.com>,
	Ishaan Dandekar <ishaan.dandekar@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-usb@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH 2/2] USB: quirks: read strings first for ShanWan pads and Xbox 360 clones
Date: Mon, 14 Dec 2026 02:12:21 +0100
Message-ID: <20261214011221.850592-3-tomas.prochazka1884@seznam.cz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214011221.850592-1-tomas.prochazka1884@seznam.cz>
References: <20261214011221.850592-1-tomas.prochazka1884@seznam.cz>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShanWan game pads (tested with a "ZD-V+ Wired Gaming Controller") start
as 2563:0575 and re-enumerate in a mode that depends on how the host
talked to them. If a string descriptor is the last descriptor read
before SET_CONFIGURATION, the pad falls back to a HID-only mode
(2563:0526) without rumble. If not, it switches to an Xbox 360
compatible mode (045e:028e, bcdDevice 1.10) that xpad drives with
rumble. In that mode, too, it switches to 2563:0526 in the same case.

Results of plugging the pad in from power-off repeatedly, with single
quirks toggled off through usbcore.quirks:

  strings before config descriptors       045e:028e  20/20
  2563:0575 strings after them            2563:0526  10/10
  045e:028e strings after them            2563:0526   9/10

In the remaining attempt, the pad got stuck at 2563:0575 after sending a
corrupted HID report descriptor, a rare problem that is unrelated to the
order of the requests and appears to be a bug in the controller.

Further tests with a modified kernel showed that reading only one of the
standard strings between the configuration descriptors and
SET_CONFIGURATION is enough to make the pad switch to 2563:0526, and that
sending GET_STATUS before SET_CONFIGURATION does not prevent it, while
reading the configuration descriptor again after the strings does.

Add USB_QUIRK_STRINGS_BEFORE_CONFIG to the existing 2563:0575 entry from
commit f3988e68fc08 ("usb: quirks: Add ShanWan gamepad to quirk list"),
and add it for 045e:028e limited to bcdDevice 1.10, which Xbox 360
controller clones from several manufacturers report (e.g. ShanWan,
CHIPUNION, Xiaoji/GameSir and ZhiXu). The quirk is also needed under
045e:028e itself, because the pad decides again after it re-enumerates
with that ID. A device that matches without needing it only gets the
same requests in a different order.

Signed-off-by: Tomáš Procházka <tomas.prochazka1884@seznam.cz>
---
 drivers/usb/core/quirks.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/core/quirks.c b/drivers/usb/core/quirks.c
index 8f4aba9b191e..e04ffca58d9e 100644
--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -229,6 +229,10 @@ static const struct usb_device_id usb_quirk_list[] = {
 	/* Microsoft Wireless Laser Mouse 6000 Receiver */
 	{ USB_DEVICE(0x045e, 0x00e1), .driver_info = USB_QUIRK_RESET_RESUME },
 
+	/* Xbox 360 controller clones, such as ShanWan pads in XInput mode */
+	{ USB_DEVICE_VER(0x045e, 0x028e, 0x0110, 0x0110),
+	  .driver_info = USB_QUIRK_STRINGS_BEFORE_CONFIG },
+
 	/* Microsoft LifeCam-VX700 v2.0 */
 	{ USB_DEVICE(0x045e, 0x0770), .driver_info = USB_QUIRK_RESET_RESUME },
 
@@ -604,7 +608,9 @@ static const struct usb_device_id usb_quirk_list[] = {
 	{ USB_DEVICE(0x2386, 0x350e), .driver_info = USB_QUIRK_NO_LPM },
 
 	/* ShanWan Wireless Gamepad */
-	{ USB_DEVICE(0x2563, 0x0575), .driver_info = USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
+	{ USB_DEVICE(0x2563, 0x0575), .driver_info =
+			USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE |
+			USB_QUIRK_STRINGS_BEFORE_CONFIG },
 
 	/* UGREEN 35871 - BOS descriptor fetch hangs at SuperSpeed Plus */
 	{ USB_DEVICE(0x2b89, 0x5871), .driver_info = USB_QUIRK_NO_BOS },
-- 
2.56.1

