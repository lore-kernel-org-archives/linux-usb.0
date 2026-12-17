Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530407;
	b=x7Iy93H3w5xQPwahdajkB30jXXEbhz0+WlAv+ObS9O3yQpkRumZHL/poOmPeRCp9PrgQ
	 U5PXeh9kiQ6W+PyzaK8RYmvmvjY3tCRTDQDzqpdOmQ1vclYZBpSzlzyhdA7f28MH0AHQO
	 v/UWxJOlAWFLaVO2aS7ppy1+eDllJGa9UHarh8GWYaSb9d9Zj6f6IYogWvexlFbG2WRYr
	 LAbtfDDRhk5R+wZ1z8Ejbdtj/7WBpgWSR6Zca+UPLmTxqmf9TvDaCLKzPIhST/noddKo2
	 Xz+daAmVIqNHWQ5XLMaSkWmbdtAitfWOu5aPwgEfBUSRBK8xXj8fiM62nUIxsmrDgCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zyiTC7zuqPpp/XCGOg6QpOu+1NmFXAjenCaIQl/GxDM=;
	b=Zb4jIWDuwPrhxdATn7pCvsOBkcM2p7S3LhACwNxheFI578vOAzI8KTHC6S7Hap4G6opv
	 TaXWW84Ty9WBbOMEd/9dFJpZqkSJWByHgpZ1EqD0NTugCWe+LFhZ1yee2DxLujBmmI/8/
	 R1UQUhW3ALZ+/STepNJdLN49m/9y/TAwfDpysLi9GH3EG5YSZcJ0Yp3QwXanUUhEJUuGg
	 HeewRHOhDW/s6v6ksUaYN/NEzdf08SdGxA4ar4h5NHxUhH9mwAPlwRMfX1UKrxSr+L9nn
	 8C8XqYbb3AoSDXN5HBI92NraurQ39+zxiSgBN3ildwqnoFOMGT5GfVsZugQqiNX2+xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X7Mbi0Ka;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A14606A690
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 18:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3A14606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X7Mbi0Ka
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so457505a91.0
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 10:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797530406; x=1798135206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zyiTC7zuqPpp/XCGOg6QpOu+1NmFXAjenCaIQl/GxDM=;
        b=X7Mbi0KaHDSj/FzFLuJ3Y/oc7OWx5jLBxIYAg6qPQBPUH3RWezgINBzHvN32CakPUE
         fIk/3wZQkNneEMEhpypJqvF4q9yx2VObdtDGGqq1l0oYzMj0B1bcZFSMsUX0vG1yTshr
         zxvdiusm7QXH3i2iwE41AKJSdh+cwuTpFqoATpdNdpY1/bKz47FWSpe4l8OKo06aRunA
         +MVPRWPwB5fEfqBqazS2eRIIARu0sjV92aDsklz5BFn96C7UYzSyb/lw12tCMRToozo4
         lN96NDNeX2GrW11f2Y7gk5C96H2Eg12K8P+mpPx6A+4nBeSZBGc1HNyNJnYo9MQstCF2
         fpxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530406; x=1798135206;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zyiTC7zuqPpp/XCGOg6QpOu+1NmFXAjenCaIQl/GxDM=;
        b=eUx20kJ9pDIXW66VxLhYOsLPCCMlWuH9vqlG1bVydzTSX8OPu0BIjIPgzncF7eq1AX
         XUAGsz83RCf9dQqeQ4lQzJ1xDXajlE2Fner7dpU9aBXSuBKFs9g4GE70S3ddFWv2a1J6
         RlercupnfzIj7RTOXTMZr1DxRXAGUbEo2VnyxtYAlLFRBROrKBnpEa9NO9XfuXSTZVjP
         VEHyDbJm6SLI//rpfMz/zJdc0bwGwV8fML0f2efbvmgrGymZKWGUzdHHnvhJK/Kxazyc
         tXG3yy8ybYIOkGeONYCwLzmGoykjTzuGH9BmYr4EUxdfvMT3gUn1xAjz2conwDUtkvQj
         CHhw==
X-Forwarded-Encrypted: i=1; AL+hErE6kKUJAWx8DpmdNqvanblT8xbD7dr6W7nOF46K3RgWkOX9K09D1Gr0xZLbmUzUUwvw45geLbqT7H4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtK5Y72yg7C+d/DtcJSFzXspYhkYdG/hHzin2GYfpVhRB2086/
	2sAZr41gnhiCi7rCJLn7zRZx/kqthughS5lC1n8s7izLTJthXXIoDMfB
X-Gm-Gg: AZFdTZf3ECZ2kBa5jcuLAH8O1Z5/n7TZ7TCtJkCZ964xzLOYToS8ebjDwK0kQ5mrX8C
	S1w/HOf7/bhjwKip8y/Uv5on1nP0ZMUHBvbb9CDYaCHj9jB6+ZIyi0zoM18g2EJ4SChgsN0+SgK
	ra2tt4BMhznNDtMZFD134AaRuJe6LznLIWc2VitGGbL1977xeMiHxOGztCdNq9FhTsKk22xfXM8
	QsI7rZZ1O+E24fvzmOa7T7yTVhxyLpTOd8gUNwqnXPnnIqyTndZMxmFa4xNH5va6/4jf6rAnagm
	YP/8N5N99QBMy5X8F20iEFCy7v+L9UffF/6hM70Dhp5WrOO3zLtSvJ+DPL/dL8pmxF/cZfdO6qq
	TDfxDI4ntg+ePBdIsdvRDRqOXPkMM0KLyApt7uc4tkdxyU58IHcVAMlB8xTj9LRBDeZZBBbugVd
	60/Vq6ifyp+O2UoBEKhv4RBetjt8vV8nJTcU30DCw4UEwr4CUP6SAE7I8cHJsBSCcz9WoZ/nhhk
	H8Fz6zyRqArtF7LVc9ND0Fv4DC5wSaMYrRcgSi6iiHyrJ8SZ/mm8mGGQNtQvOpODnCoZ2oufn3R
	iEXTzM+szflMJ7IYDhS5mlaZMdVitWoUdYBh7sTLy0vI0zKc08YyAm/B7Cltxg==
X-Received: by 2002:a17:90b:55cb:b0:3a4:9dd7:296f with SMTP id 98e67ed59e1d1-3b96ff9b10amr1922709a91.40.1797530406043;
        Thu, 17 Dec 2026 10:00:06 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b951712b8esm11370852a91.1.2026.12.17.10.00.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:00:05 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neill Kapron <nkapron@google.com>,
	linux-usb@vger.kernel.org,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH] usb: gadget: f_hid: free the previous IN request on repeated set_alt
Date: Thu, 17 Dec 2026 17:59:38 +0000
Message-ID: <20261217175938.485373-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

hidg_set_alt() allocates a new IN request and stores it in hidg->req
without looking at the old one. composite_setup() calls ->set_alt()
directly for SET_INTERFACE, without ->disable() in between, so a host
that sends SET_INTERFACE for the HID interface again while the function
is active loses the previous request and its buffer. hidg_disable() is
the only place that frees hidg->req.

Free the old request before replacing it, under write_spinlock and with
the same condition hidg_disable() uses: not while write_pending is set,
because a writer may still own the request.

Fixes: 749494b6bdbb ("usb: gadget: f_hid: fix: Move IN request allocation to set_alt()")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Tested in QEMU (arm64, KASAN + kmemleak + lockdep) with a hid function bound to
    dummy_hcd (report_length 8, no_out_endpoint=1). The host side detaches usbhid and
    sends USBDEVFS_SETINTERFACE(interface 0, alt 0) 200 times in a row, then unbinds
    the UDC and scans kmemleak twice:
    
      before: 200 of 200 succeeded, 266 kmemleak reports with hidg_set_alt() in the
              backtrace (usb_request from dummy_alloc_request() and its buffer,
              both allocated by alloc_ep_req() in hidg_set_alt())
      after:  200 of 200 succeeded, 0 kmemleak reports, no KASAN, BUG or WARNING
              output, and a write to /dev/hidg0 after the SET_INTERFACE loop still
              succeeds (the new request is usable)
    
    Not covered: a SET_INTERFACE that arrives while a write() to /dev/hidg0 is in
    flight (write_pending set). That case is deliberately left alone, as in
    hidg_disable(), because the writer owns the request.

 drivers/usb/gadget/function/f_hid.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/gadget/function/f_hid.c b/drivers/usb/gadget/function/f_hid.c
index 8f8247ac69e95..dd6caf3e7cf9f 100644
--- a/drivers/usb/gadget/function/f_hid.c
+++ b/drivers/usb/gadget/function/f_hid.c
@@ -1121,6 +1121,13 @@ static int hidg_set_alt(struct usb_function *f, unsigned intf, unsigned alt)
 
 	if (hidg->in_ep != NULL) {
 		spin_lock_irqsave(&hidg->write_spinlock, flags);
+		/*
+		 * A repeated SET_INTERFACE reaches us without hidg_disable()
+		 * in between, so the request from the previous call is still
+		 * here. Free it unless a writer owns it, like hidg_disable().
+		 */
+		if (hidg->req && !hidg->write_pending)
+			free_ep_req(hidg->in_ep, hidg->req);
 		hidg->req = req_in;
 		hidg->write_pending = 0;
 		spin_unlock_irqrestore(&hidg->write_spinlock, flags);
-- 
2.43.0

