Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.78.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798432060;
	b=zyQ+8LxvDkJ8G4p1GJmJ75vuqZCqEHSNLE7NBhLDKE+V2O7UzLGSvipbMWXWYDYfNSXV
	 Xsqa+3Mv+Qk1m1l3pAhGGDqaSxeLnJpldtP2vcUo76ArxTELVriPg5A4ZSdnjk7BvCNb7
	 8T/Kt1h5SlFDLsiNkzrRtXVq4y4Bv8zqvbLAFJ4otvaND/k4UtifbxHhqbxUqlkfpfwYz
	 +7v78UesA5Tw08G4ZMNrk85YmsVpQfNCUYoXBnWpGbwtbGaKwT69mnoTOsXMmaRcUJLQO
	 4cCQ0p8tZ4d9DgEul+mD9Zjohuibj/EjjAD/3VF2kjYIDyHXJE1Qese44J2Y8bb3qew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798432060;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=sWAow9h/B6vF0AEqKmJQH5Y6SRrY+oSSb0PlwJPguBo=;
	b=CJ1EMlOYRTP3kxeBbxvC25zznmSU/cXeOKb+0fpnf4vAoDA4H5eWF4fyqSzB+huGCx8p
	 eJmqLZE5rYPyRHFqGpclkKOcpHeCjNbFCGnqz6kHJt8kKstDrdAWwKoXMP23Jg3uWbxq2
	 QPMJ09Npw1Pz4IE7heVjzBhcDdCrywC9284ME2vlAWoy7zYXpYIJQpSlgwWYvne093cAW
	 htAGB8mN6YX/UCiB6+tZtiFCInlDwOa3CWKCgRkdebHGCwmZd18j4ze0K68cFduD3/dqI
	 e2IPNZ459AiB9ZmXVLGueDbu260fH9UcNf+9H0ZIAvXIIzwvWXnWSzLuKKs+BRN6IAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seznam.cz;
	spf=pass smtp.mailfrom=seznam.cz;
	dkim=pass header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=IydodGVR;
	arc=none smtp.remote-ip=77.75.78.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.78.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD4F606A31F;
	Mon, 28 Dec 2026 04:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DD4F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seznam.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seznam.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=IydodGVR
Received: from email.seznam.cz
	by smtpc-mxd-6bbcf5698-nhqn5
	(smtpc-mxd-6bbcf5698-nhqn5 [2a02:598:64:8a00::1000:a12])
	id 38b4124f88c2201f3ea32212;
	Mon, 28 Dec 2026 05:27:13 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=seznam.cz; s=szn1;
	t=1798432033; bh=sWAow9h/B6vF0AEqKmJQH5Y6SRrY+oSSb0PlwJPguBo=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	b=IydodGVRSYJ5RFllHaiwwnRg2B/TK4PXaAOul6iRe7PYqRC1qiyohKlBuAiEH2AYr
	 lQUezylkKSOiCJSazKZb4S0X1/2kRsiXyF3tU/wp98o0iuCWrrEEcWbJGwFX91DHrU
	 f4PvZHR6/p5qCD9fPLhcoBmWn2O9pojA+k4oIKybGVmFXioXTAk755zwRpxblCtswZ
	 zt4k1+gWPTz/bUsvoExhDWNHnk3dRQv6Z13thx1/uKIUbW0NIKc5eiQ9jsjky5JNEW
	 pg1FUstWzD9hCil45+c9gW7iTUbqOhaFgbhvE75y+Laxqihow2V8GYRI05ipJh9/8r
	 R2Gl2ks6u8FOA==
Received: from NETHERITE-LOPATA ([5.104.23.254])
	by smtpd-relay-5dfd47847-ckfw6 (szn-email-smtpd/2.1.9) with ESMTPSA
	id a3e976b6-fcd7-4367-a70a-292c9656fb66;
	Mon, 28 Dec 2026 05:26:22 +0100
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
Subject: [PATCH v2 2/2] USB: quirks: re-read descriptors for ShanWan pads and Xbox 360 clones
Date: Mon, 28 Dec 2026 05:25:58 +0100
Message-ID: <20261228042558.2838408-3-tomas.prochazka1884@seznam.cz>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228042558.2838408-1-tomas.prochazka1884@seznam.cz>
References: <20261228042558.2838408-1-tomas.prochazka1884@seznam.cz>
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
before SET_CONFIGURATION, the pad falls back to Android mode
(2563:0526), which is HID-only and has no rumble. If not, it switches to
an Xbox 360 compatible mode (045e:028e, bcdDevice 1.10) that xpad drives
with rumble. In that mode, too, it switches to 2563:0526 in the same
case.

Results of plugging the pad in from power-off repeatedly, with single
quirks toggled off through usbcore.quirks:

  quirks                        pad ends up in
  both entries (default)        Xbox 360 mode (045e:028e)  19/20
  2563:0575 without re-reading  Android mode (2563:0526)   10/10
  045e:028e without re-reading  Android mode (2563:0526)   10/10

In the one outlier, the pad got stuck at 2563:0575 after sending a
corrupted HID report descriptor, a rare problem that is unrelated to the
descriptor requests and appears to be a bug in the controller.

Add USB_QUIRK_REREAD_DESCRIPTORS to the existing 2563:0575 entry from
commit f3988e68fc08 ("usb: quirks: Add ShanWan gamepad to quirk list"),
and add it for 045e:028e limited to bcdDevice 1.10, which Xbox 360
controller clones from several manufacturers report (e.g. ShanWan,
CHIPUNION, Xiaoji/GameSir and ZhiXu). The one log of a genuine
Microsoft wired controller I could find shows bcdDevice 1.14. The quirk
is also needed under 045e:028e itself, because the pad decides again
after it re-enumerates with that ID. Other devices that match only get
three extra descriptor requests during enumeration, and on reset if they
have a serial number.

Signed-off-by: Tomáš Procházka <tomas.prochazka1884@seznam.cz>
---
 drivers/usb/core/quirks.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/core/quirks.c b/drivers/usb/core/quirks.c
index 85db950eed1e..d4b21dba1f5c 100644
--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -238,6 +238,10 @@ static const struct usb_device_id usb_quirk_list[] = {
 	/* Microsoft Wireless Laser Mouse 6000 Receiver */
 	{ USB_DEVICE(0x045e, 0x00e1), .driver_info = USB_QUIRK_RESET_RESUME },
 
+	/* Xbox 360 controller clones, such as ShanWan pads in XInput mode */
+	{ USB_DEVICE_VER(0x045e, 0x028e, 0x0110, 0x0110),
+	  .driver_info = USB_QUIRK_REREAD_DESCRIPTORS },
+
 	/* Microsoft LifeCam-VX700 v2.0 */
 	{ USB_DEVICE(0x045e, 0x0770), .driver_info = USB_QUIRK_RESET_RESUME },
 
@@ -637,7 +641,9 @@ static const struct usb_device_id usb_quirk_list[] = {
 	{ USB_DEVICE(0x2386, 0x350e), .driver_info = USB_QUIRK_NO_LPM },
 
 	/* ShanWan Wireless Gamepad */
-	{ USB_DEVICE(0x2563, 0x0575), .driver_info = USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
+	{ USB_DEVICE(0x2563, 0x0575), .driver_info =
+			USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE |
+			USB_QUIRK_REREAD_DESCRIPTORS },
 
 	/* UGREEN 35871 - BOS descriptor fetch hangs at SuperSpeed Plus */
 	{ USB_DEVICE(0x2b89, 0x5871), .driver_info = USB_QUIRK_NO_BOS },
-- 
2.98.0

