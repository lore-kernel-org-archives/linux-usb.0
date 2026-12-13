Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190860;
	b=sE6rWsVnqDnVyixJ2dKxlQ/qYlQmfhr5a+il1FIv9v6aD4ok2R73bSFHt/SfTXDaoaQR
	 jkE4CUTkd5uMjR8g0diE6d1ZHFNWCDI9snKJxr3qk7+0FfFj2sCXod/4DZgljOt91CdFP
	 W6DVo920xeC6dCYuOAbnyuvFqfP6oJB8gDnKetozihD3+1A89b2ZdhP3nPtKbfJyLFGH1
	 rkd9x5RiQKZ5U1Eut+Tsqtpbp+ifnYoZNWl+uMMask1Cb/TG8646ZciYvuV7o7uva0wJQ
	 ow8ck2h8GdnpjaZzjFzRAaRaTmzAZqWj7ggv4qgLe7ZUvDv6TB92SmEupKKaKoe3rNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190860;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=7IEhaZ1nU+3hZ8rwnnOz1LdOMuVmC+950teaDzHy85I=;
	b=gX6lnP268qLO5caubW0mnjibVa2beU7KJA5QLuBR+uDxeJrm12mUSKexelnVciT73qhB
	 3Xt96VE+czkba0SoDvB22L/crewP5eSsQCxoY55YrNLBbin6glUhWC1ZzRs9HuWhmhXXi
	 9oJLHsY5j7yNusPDV1cXMEl27QHjfUJH+dEnEOawAlALOAOimgP+CmQklTsP4fKEsVDBf
	 02oI+RramD6NIqNj7mBxHTwvWPypsx7yrkQVPLfvzya3OybfB3sl3qYGHJwEJjOehb7JW
	 8TP6yv+jroiV0RnrnTfqMHnyQbP5nlhfwvgThmsbwdfgXqqukLssFr++r+M4Uwqgjog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=marulee.dev;
	spf=pass smtp.mailfrom=em1321796.marulee.dev;
	dkim=pass header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=g9mbjUDv;
	arc=none smtp.remote-ip=158.120.83.83
Received: from a4i851.smtp2go.com (a4i851.smtp2go.com [158.120.83.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3683D606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 19:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3683D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=marulee.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1321796.marulee.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=g9mbjUDv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marulee.dev;
 i=@marulee.dev; q=dns/txt; s=s1321796; t=1797190853; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=7IEhaZ1nU+3hZ8rwnnOz1LdOMuVmC+950teaDzHy85I=;
 b=g9mbjUDvxdzMxn5P5ryW+uM01KY8Wvsd5EWPux/aZgGUC/gwZ++y52VcoMmDcttbEcaTF
 GkXFQfnehxeCNHmbBMIlnNmptMFi/SBatxfjAEd0OmW9LW1647wQXWhx54dbCsrDeOtFVYG
 r11JFW0YJ7cREFOqD6Yz2tnip0skCrm0gPGMxRnHWE2waZ9u+RQqEcYjlH3IpaZx5irw9H4
 6fmMB/pzb5Uq5bK1lz5F4gQQ/0G5O+VNMGDoPLQRbf198KerEum29UmjkAYYeJYNAM4KcZP
 Uh1HEPI1f1a0ftgIX+mtyn89OOorDNiRgEJ+A8z867UMSiF69n0qtGg9CYnw==
Received: from [10.158.251.100] (helo=localhost.localdomain)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <contact@marulee.dev>)
	id 1xcpRA-FnQW0hPs7qN-AdrU;
	Sun, 13 Dec 2026 19:40:48 +0000
From: Yongjin Lee <contact@marulee.dev>
To: valentina.manea.m@gmail.com,
	shuah@kernel.org
Cc: i@zenithal.me,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org
Subject: [PATCH v2] usbip: stub: reject ISO frames outside the transfer buffer
Date: Mon, 14 Dec 2026 04:40:24 +0900
Message-ID: <ecf6252f995c803b8fc34999f6f3082ca6a80674.1797187895.git.contact@marulee.dev>
X-Mailer: git-send-email 2.47.1.windows.1
In-Reply-To: <55435fd3-e6b6-4e14-946a-3764910ebf93@marulee.dev>
References: <55435fd3-e6b6-4e14-946a-3764910ebf93@marulee.dev>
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
Feedback-ID: 1321796m:1321796ahC1hyf:1321796soTqYOxhgm
X-smtpcorp-track: k4VufVxCiw0z.-ocRjHRbfLtC.VbqNgwiyOu0

The stub allocates the transfer buffer from CMD_SUBMIT's
transfer_buffer_length, but usbip_recv_iso() copies peer-supplied ISO
offset and length values into the URB without checking their requested
range. The HCD can then use a frame range outside that buffer.

On mainline revision 28a23309c8e40d651faf4cc3cc9b71458a11b987, a
no-IOMMU QEMU xHCI test with an exported synthetic ISO IN device showed
a peer-supplied out-of-range frame changing a separate guest RAM page.
The test used a privileged observer to identify the target address; it
does not establish unassisted address selection or a privilege gain.

Reject a STUB frame if its offset exceeds transfer_buffer_length or its
length exceeds the remaining bytes. Check before copying the descriptor
into the URB and signal a TCP error on malformed input. In the QEMU test,
the guard rejected the request. The check returns before stub_rx.c calls
usb_submit_urb().

OpenAI Codex assisted with tracing the input and drafting this fix.

Fixes: 4d7b5c7f8ad4 ("Staging: USB/IP: add host driver")
Link: https://lore.kernel.org/linux-usb/179705376184.2692759.18314132770948104007@proton.me/
Signed-off-by: Yongjin Lee <contact@marulee.dev>
---
 drivers/usb/usbip/usbip_common.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/usb/usbip/usbip_common.c b/drivers/usb/usbip/usbip_common.c
index 100f8920624b..ca0477d860a6 100644
--- a/drivers/usb/usbip/usbip_common.c
+++ b/drivers/usb/usbip/usbip_common.c
@@ -717,6 +717,15 @@ int usbip_recv_iso(struct usbip_device *ud, struct urb *urb)
 	iso = (struct usbip_iso_packet_descriptor *) buff;
 	for (i = 0; i < np; i++) {
 		usbip_iso_packet_correct_endian(&iso[i], 0);
+		if (ud->side == USBIP_STUB &&
+		    (iso[i].offset > urb->transfer_buffer_length ||
+		     iso[i].length > urb->transfer_buffer_length - iso[i].offset)) {
+			dev_err(&urb->dev->dev,
+				"recv iso: frame %d outside transfer buffer\n", i);
+			kfree(buff);
+			usbip_event_add(ud, SDEV_EVENT_ERROR_TCP);
+			return -EPROTO;
+		}
 		usbip_pack_iso(&iso[i], &urb->iso_frame_desc[i], 0);
 		if (urb->iso_frame_desc[i].actual_length >
 				(unsigned int)urb->transfer_buffer_length) {
-- 
2.43.0

