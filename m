Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257489;
	b=0jZm3Rs8swqR75MWQVh5e3TEoRJGW8YBp9lWFsia68aYHI58kgaUg6XIaIx/XbPh/2aQ
	 wmHpsZV5uIESoPyzLmmJHgCU2apwsAl0v/7Mnh4M/wks1AZdJOeyYAg9WBspYT4gt0Ifc
	 W+XVYDIBdQ0fHW9YyFaEYxa8algn8vQJHMQVMfYC6npwo6U7keLNoPlJ5ysuTDtCzhGD2
	 uhlTsmg5xDXZPSyQWtJKJzrf/vBY5FSiC8yGebYjLngLH9jVfPn4pgk+TvlAnEKykJJns
	 rPaZhAz3idgr60s6YfC6EDqKZwDm4kqn3ypg0SHRAWJ8x25DS/xx8L2p/XOKXUaetpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257489;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=+vdYPqT1pnimTiYLtSgIp0glgsbQbJZNM6w7YaHTgwY=;
	b=dlZ+cGpDY4F6eN9vEwWjNXVCkZnx/DZjiAXmnlk6IomKE2DkNKMsWV3iLaIqBMG1fjv9
	 3Hj4u8LFbVEMYdDPd9F7S2blhh2J+PCzq4TZg3V8GCnsoXDpiy1mL4f80P6kaAs8kkSHl
	 1SkAVtBHaYc5uVYPJHX/CoKByk6KzgdPHrfWtMTpRq9CeT7Pjm1Zd42aM/yh8nOq91Cza
	 1prPtTCYn+zUysJKkH0RgFM06B3h5b9bU8rPvridMaJTBaQtdU4oHOOOBJd1GfMPW8sYx
	 FXDLxmjjm4BbAb0Acl8iMKEWgYPMtaS4iQUQZHmexAfvItEquLwooHgULfxdZnAyTNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=marulee.dev;
	spf=pass smtp.mailfrom=em1321796.marulee.dev;
	dkim=pass header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=fEpMZj0V;
	arc=none smtp.remote-ip=158.120.83.83
Received: from a4i851.smtp2go.com (a4i851.smtp2go.com [158.120.83.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D88606A329
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 14:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00D88606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=marulee.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1321796.marulee.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=fEpMZj0V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marulee.dev;
 i=@marulee.dev; q=dns/txt; s=s1321796; t=1797257488; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=+vdYPqT1pnimTiYLtSgIp0glgsbQbJZNM6w7YaHTgwY=;
 b=fEpMZj0VBrhs30kgMMDlWJIWrKvoz8W621Nl/z/4CsU4toYuJbkl1vJuWsukz+0V7iLTw
 7UzKcdsYbav0ODWB3jMxE57dwqXmDsRjti5PP3fzOTw9reQLy6ZqBZtXmkk7wp5JutoCtlW
 jAgUr0UKh3qrNqRhFaj1zTKPQo0WwjBUPgNFyT+uL4KxUauWxeKfIlfKkr7xoEmCflrx6IF
 i1oMMR0178MZ3kv6Hd3vZrCCbtpiqOCQTCaqaOYZV0dNn2OaPt8zc8I9hNTh24kLHxY63I7
 bDDc01PWUl2qBugD0aeTzutXMujqq1sO4Ca+1xdNKqb8gGEZky3VcKaDk+Fw==
Received: from [10.158.251.100] (helo=localhost.localdomain)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <contact@marulee.dev>)
	id 1xd6lr-FnQW0hPwvgF-affG;
	Mon, 14 Dec 2026 14:11:20 +0000
From: Yongjin Lee <contact@marulee.dev>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	addcontent08@gmail.com,
	shuah@kernel.org,
	valentina.manea.m@gmail.com,
	i@zenithal.me,
	linux-usb@vger.kernel.org
Subject: [PATCH 6.18.y 2/3] usb: usbip: validate iso frame actual_length in usbip_recv_iso()
Date: Mon, 14 Dec 2026 23:10:37 +0900
Message-ID: <20261214141038.1276-3-contact@marulee.dev>
X-Mailer: git-send-email 2.47.1.windows.1
In-Reply-To: <20261214141038.1276-1-contact@marulee.dev>
References: <20261214141038.1276-1-contact@marulee.dev>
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
Feedback-ID: 1321796m:1321796ahC1hyf:1321796sappeat9VP
X-smtpcorp-track: ChF6wr_HLoQJ.seqRzElgnxOB.oCJn7wTKADh

From: Kelvin Mbogo <addcontent08@gmail.com>

commit 591c1d972d8f19862ecd7279c7ef4df48b0a9b33 upstream.

usbip_recv_iso() sums each frame's actual_length into an int
accumulator without checking the individual values first:

    total_length += urb->iso_frame_desc[i].actual_length;

A malicious server can send actual_length = 0xFFFFFFFC for one frame
and a small value for the other, making the signed sum wrap around to
match urb->actual_length.  The sanity check passes, and usbip_pad_iso()
later computes a negative actualoffset, feeding it to memmove() as a
source pointer - reads before the allocation, leaked to userspace via
USBDEVFS_REAPURB.

Reject any frame whose actual_length exceeds transfer_buffer_length
(one frame can't carry more data than the whole buffer), and widen the
accumulator to u32 so that many moderately-large frames can't wrap it
either.

Signed-off-by: Kelvin Mbogo <addcontent08@gmail.com>
Link: https://patch.msgid.link/20260325103640.8090-2-addcontent08@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Yongjin Lee <contact@marulee.dev>
---
 drivers/usb/usbip/usbip_common.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/usbip/usbip_common.c b/drivers/usb/usbip/usbip_common.c
index 9e878b029..f8d1d1167 100644
--- a/drivers/usb/usbip/usbip_common.c
+++ b/drivers/usb/usbip/usbip_common.c
@@ -677,7 +677,7 @@ int usbip_recv_iso(struct usbip_device *ud, struct urb *urb)
 	int size;
 	int i;
 	int ret;
-	int total_length = 0;
+	u32 total_length = 0;
 
 	if (!usb_pipeisoc(urb->pipe))
 		return 0;
@@ -718,14 +718,23 @@ int usbip_recv_iso(struct usbip_device *ud, struct urb *urb)
 	for (i = 0; i < np; i++) {
 		usbip_iso_packet_correct_endian(&iso[i], 0);
 		usbip_pack_iso(&iso[i], &urb->iso_frame_desc[i], 0);
+		if (urb->iso_frame_desc[i].actual_length >
+				(unsigned int)urb->transfer_buffer_length) {
+			dev_err(&urb->dev->dev,
+				"recv iso: frame actual_length %u exceeds buffer %d\n",
+				urb->iso_frame_desc[i].actual_length,
+				urb->transfer_buffer_length);
+			kfree(buff);
+			return -EPROTO;
+		}
 		total_length += urb->iso_frame_desc[i].actual_length;
 	}
 
 	kfree(buff);
 
-	if (total_length != urb->actual_length) {
+	if (total_length != (u32)urb->actual_length) {
 		dev_err(&urb->dev->dev,
-			"total length of iso packets %d not equal to actual length of buffer %d\n",
+			"total length of iso packets %u not equal to actual length of buffer %d\n",
 			total_length, urb->actual_length);
 
 		if (ud->side == USBIP_STUB || ud->side == USBIP_VUDC)
-- 
2.43.0

