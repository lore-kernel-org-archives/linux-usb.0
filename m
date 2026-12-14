Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257491;
	b=va+h74dPihyZy2VjT8iIBi0brvZ7qq6HMRjmt0bomb0JKj/17cfCD5Bl3lHN0zo2AazI
	 G7v3c6L7f5WHkCUZccVjzoXTjeS5ljllP9WyB3HADJxihZqUfpJoUpdjLABsWo4aNx68w
	 fRy0gnJHKMR0A9ypSbMazgQhq3K7hE1F+5P/lIjXUlmi7zoIC+nSVASVJYlB1JXz/+3C2
	 fP82adPw6Vua3L/xYXVJzY1cI92LdatQkZL2cXEs/SFNfoOBnr+JHg9kkCAJDedmVT9ux
	 AH+8s682sHHueEoPkm+OoulF7gZmKVZ52wdrn7vZp4BVIBfX8luGum4Expaz3aH2rWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257491;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=p8Vw5AHM6MO+fT28kRU79N+BxBqF+BOuJdqVAldC3Bk=;
	b=uoPs2olV59dxIzt1lBrTNrb0erQ+dnEgeFzMGH4KFpoTa7kJyqJNJ/aJtzHATtBZYEB5
	 aXPDh06S1vcsxbAOEboCpSDvqG0pJHD9sj15zJnWp3fb/YlZYCsfCzTMypuzMFuW/JKr3
	 yQj2uopCC+FX5sHzwFrZiQZmq03+o7N+18U9iGl87xs/dJEL5truf8CUBwWVsBz2CK2NT
	 uUH9eir/HGg3UpVjL1rlXc+kf25/g+H+shN0hcDulr+HO6ZQxScimkpROS8HdjVw0PJsk
	 OFzSxk0bDL1Ru/+A7wXE3ViWTf67RMz/4m8j3JZn0A2B6V6bTQr5MvvKPAZdjmimT7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=marulee.dev;
	spf=pass smtp.mailfrom=em1321796.marulee.dev;
	dkim=pass header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=m8vCweDj;
	arc=none smtp.remote-ip=158.120.83.83
Received: from a4i851.smtp2go.com (a4i851.smtp2go.com [158.120.83.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A9B1606A329
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 14:11:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A9B1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=marulee.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1321796.marulee.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=m8vCweDj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marulee.dev;
 i=@marulee.dev; q=dns/txt; s=s1321796; t=1797257490; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=p8Vw5AHM6MO+fT28kRU79N+BxBqF+BOuJdqVAldC3Bk=;
 b=m8vCweDjX24mxBPlvXeF5NmD5o28u/QQyTXB9sZ7lsCCoWUXZ93XrJyuKI4O7r00W8k0S
 Je8TYnb4Iq6etEOuStpTHlOY5LvJCKFPX9p1V0B0f4weUhFglP99LQBhzSbZq5UGrIWwjKp
 vSwhwYmCpSCqljv4p53P5wA560ikke6SZt8NBsqul5aoiirtTMpYMuUu6JNqNwbJKIFrMg+
 jd/2YoL2NgeIlnqlOcdc3hh+cCqckGGXS6U/S1JEZMdLl/pSno713EGXCHLwopDhD1Z6Gyw
 u1E1r6hdvptgLKp0QcEzP+VbV6cKh/lW7SkuzguZy7pZHnsMQpug9zPGAAwQ==
Received: from [10.158.251.100] (helo=localhost.localdomain)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <contact@marulee.dev>)
	id 1xd6lv-FnQW0hPwvgF-b30L;
	Mon, 14 Dec 2026 14:11:24 +0000
From: Yongjin Lee <contact@marulee.dev>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	addcontent08@gmail.com,
	shuah@kernel.org,
	valentina.manea.m@gmail.com,
	i@zenithal.me,
	linux-usb@vger.kernel.org
Subject: [PATCH 6.18.y 3/3] usb: usbip: fix OOB read/write in usbip_pad_iso()
Date: Mon, 14 Dec 2026 23:10:38 +0900
Message-ID: <20261214141038.1276-4-contact@marulee.dev>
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
Feedback-ID: 1321796m:1321796ahC1hyf:1321796s8FsJga7Ri
X-smtpcorp-track: OHPoT6kJ7NlA.gXsTqvsVo-54.lZdAZgxINvz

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

