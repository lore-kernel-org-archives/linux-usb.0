Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258807;
	b=RdSoUdhDrZRe/9QbDBiMQIquWhWgE5S2wiolI/eo0k4eFlw8t0K+RLxadA2nnxrpxz1a
	 ExEvMvU9y/lFTWMPhmjb9v0L9XRTgr5Z7TY7jGs1Q/gpf7VT7+uH+VvzL+Jpx+Q5UHE/S
	 S2bnU3eft99pFwHnHfXbh+/6PejmxTVPFqYdHyQSNj9DFxweA/YBa738xIK/SjwgNTKIH
	 jmJSbwfC6MpNj1xtcKzhyw2ewKXD5j1hYgLZSEhMOTSsYwnJ5jJIjK2gAWItVvNciXbtK
	 +rXFEBw5YbMDka+K3DIcyWrZhfGA3nQ4HSF/EPJs78nHJw90YwjUBWuiIm8xLtgW+cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258807;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=p8Vw5AHM6MO+fT28kRU79N+BxBqF+BOuJdqVAldC3Bk=;
	b=0riaBz1hAVUo+8B6OiYX18nAIM8xrwVd8JtBi5vmEm3WVMIGTMzfn6+iJ33aU+c+mfBF
	 UheDsnEH/owaPaCbCwkC+C0hDcIZYqGR48yQt7hKmVN2P/TT2YF+v/fjaDRcD1U44JroT
	 plcAaYZ5fTEq31rCn62f0HrD/13KO87wC9RkaUuuJM8H8kMjq2zIAzpF2sA+u4IlMzaNn
	 UgSJzBU5OMva6pps+tT/JfSZiNqyYwCz+piIokNXAx4IpG3iVDlZTYzYe35pyX/j0N2Ts
	 2DfHHrKBc7fariGOh0HdbX8IS1uknmM9Ofiw9LBqg9R5B3hCNsVFb0jOh/mvsctcdHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=marulee.dev;
	spf=pass smtp.mailfrom=em1321796.marulee.dev;
	dkim=pass header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=jF+igKw1;
	arc=none smtp.remote-ip=158.120.83.83
Received: from a4i851.smtp2go.com (a4i851.smtp2go.com [158.120.83.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D945606A697
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 14:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D945606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=marulee.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1321796.marulee.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=jF+igKw1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marulee.dev;
 i=@marulee.dev; q=dns/txt; s=s1321796; t=1797258801; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=p8Vw5AHM6MO+fT28kRU79N+BxBqF+BOuJdqVAldC3Bk=;
 b=jF+igKw13xEkeOepuT6nueng5lqh09OSokwYANqTqkD62r+C55eSVKuvRBtNko0afl6fQ
 z/f2LE+OucZgO8OV0HbpAyQJK+SXPhaXybR6DVHghAWgN57hK0y7ZsXyLzekqFhnTBe9Slx
 4YvjcIj44Ywh/YUvYVuKMEaheab6LABkk4SeUz1Y8fZo9Qh671/4B+tIyMNbEB9/EvFiPOD
 JVpzmvioAhbTO8yTBD219T+u9EvcKq7mHJZU3xxF3TEN9mgftKiehroXy9EJdxDLQaDTA3y
 da2QIpZ5cXAktQMMDn27UJUFNE3JNjzP61aHWkKGz/DpA9fRZUqujraJt7Lg==
Received: from [10.158.251.100] (helo=localhost.localdomain)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <contact@marulee.dev>)
	id 1xd771-AIkwcC8kKs4-W3WZ;
	Mon, 14 Dec 2026 14:33:12 +0000
From: Yongjin Lee <contact@marulee.dev>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	addcontent08@gmail.com,
	shuah@kernel.org,
	valentina.manea.m@gmail.com,
	i@zenithal.me,
	linux-usb@vger.kernel.org
Subject: [PATCH 6.1.y 3/3] usb: usbip: fix OOB read/write in usbip_pad_iso()
Date: Mon, 14 Dec 2026 23:32:32 +0900
Message-ID: <20261214143232.521-4-contact@marulee.dev>
X-Mailer: git-send-email 2.47.1.windows.1
In-Reply-To: <20261214143232.521-1-contact@marulee.dev>
References: <20261214143232.521-1-contact@marulee.dev>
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
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1321796m:1321796ahC1hyf:1321796sYRO0YmKjX
X-smtpcorp-track: nDkiGxiBD9Tb.izUO9cqlHQ9p.2mpAGgJqw1h

From: Kelvin Mbogo <addcontent08@gmail.com>

commit 74a2287209a858470d15e2996ead2337bd293ff4 upstream.

usbip_pad_iso() repositions ISO frame data within the transfer buffer
via memmove().  Neither the source offset (actualoffset, derived by
subtracting wire-supplied actual_length values) nor the destination
offset (iso_frame_desc[i].offset, taken directly from the wire) is
bounds-checked.

If a crafted actual_length wraps actualoffset negative through the
subtraction (see patch 2/3 for the root cause), the memmove source
points before the allocation - slab OOB read, data returned to
userspace.

Independently, iso_frame_desc[i].offset is never validated against
transfer_buffer_length.  Setting offset past the end of the buffer
gives a fully controlled OOB write into whatever sits next in the
slab - confirmed with offset=400 on a 392-byte buffer, 64-byte write.

Add bounds checks for both the source and destination ranges before
each memmove call.  Use unsigned comparisons after the sign check on
actualoffset to avoid signed/unsigned conversion surprises.

Signed-off-by: Kelvin Mbogo <addcontent08@gmail.com>
Link: https://patch.msgid.link/20260325103640.8090-3-addcontent08@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Yongjin Lee <contact@marulee.dev>
---
 drivers/usb/usbip/usbip_common.c | 36 ++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/drivers/usb/usbip/usbip_common.c b/drivers/usb/usbip/usbip_common.c
index f8d1d1167..a5837c0fe 100644
--- a/drivers/usb/usbip/usbip_common.c
+++ b/drivers/usb/usbip/usbip_common.c
@@ -782,6 +782,42 @@ void usbip_pad_iso(struct usbip_device *ud, struct urb *urb)
 	 */
 	for (i = np-1; i > 0; i--) {
 		actualoffset -= urb->iso_frame_desc[i].actual_length;
+
+		/*
+		 * Validate source range: actualoffset can go negative
+		 * via crafted actual_length values from the wire.
+		 */
+		if (actualoffset < 0 ||
+		    (unsigned int)actualoffset >
+				(unsigned int)urb->transfer_buffer_length ||
+		    urb->iso_frame_desc[i].actual_length >
+				(unsigned int)urb->transfer_buffer_length -
+				(unsigned int)actualoffset) {
+			dev_err(&urb->dev->dev,
+				"pad_iso: bad src off=%d len=%u bufsz=%d\n",
+				actualoffset,
+				urb->iso_frame_desc[i].actual_length,
+				urb->transfer_buffer_length);
+			return;
+		}
+
+		/*
+		 * Validate destination range: iso_frame_desc[i].offset
+		 * is wire-supplied and must not exceed the buffer.
+		 */
+		if (urb->iso_frame_desc[i].offset >
+				(unsigned int)urb->transfer_buffer_length ||
+		    urb->iso_frame_desc[i].actual_length >
+				(unsigned int)urb->transfer_buffer_length -
+				urb->iso_frame_desc[i].offset) {
+			dev_err(&urb->dev->dev,
+				"pad_iso: bad dst off=%u len=%u bufsz=%d\n",
+				urb->iso_frame_desc[i].offset,
+				urb->iso_frame_desc[i].actual_length,
+				urb->transfer_buffer_length);
+			return;
+		}
+
 		memmove(urb->transfer_buffer + urb->iso_frame_desc[i].offset,
 			urb->transfer_buffer + actualoffset,
 			urb->iso_frame_desc[i].actual_length);
-- 
2.43.0

