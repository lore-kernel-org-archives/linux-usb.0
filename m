Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218220;
	b=rMNA1cBtRexxcf7J+TevaEZYzjcsYCkwm0gDgVo4yIOfz6sWOvYsk23ysaJ2DOirimMS
	 9704a6tjweQqargKbHPfM3687HDsAJkHDLBQI8t5rYoihOInDhfKZ3Lv3p6p8bu9AD5x2
	 GX5+tggOnZIk0dBKrV/3CpfcSIEsmk1fEmp52oq8Kc1lB4Bn5m6SpXGKfs+1QleuIg5qi
	 9qvwyYl94ZIXGfwcgCpLZuXUDzky3Yccxdc0yRMM3hrfTFeH8972D6fH712wQAFRqkuK1
	 edRveSiFmUbuR4a+z4Hgl9qCuWqyAAkTqAYPVgCAR1JRT8hzxsFElCtlR8PVgIoVCTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tSPintOZK0AokWbMTa8lBaDyjNJtJ9kyQ1cYoCeVfaE=;
	b=LdI3rPRVdNPS6bIoxNi65WsI0PK/1ybe9fqNXSG0bp1jtX+GnsgeBOdTHcjpJWcXQas7
	 ScUXYECdf9qoO7EY/tUE8+5xb8oiuxkTpRRMLflBA5rZxyiGgSs0hZo3oq1lf4U7TaYqt
	 KNVohwo7NJud0g1UNYArSmY06ACCTDZn2uiP1IlXIm6K4ccn2wEe8JPaBB6SHQj/HCgRj
	 t/d6AIEjqWuoyAFG9ARvLZQSSmZeLuAZBOOqYWwH9GBsN8UJUgfYwQzpT1bKKxwg3gZ0S
	 OLxPOyvcQ9Si0UDjkEyioYFsANooU8EMEQ3zsVQMkizjnZyF9W4pJP4IahERBR/IE9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uFeNmPpG;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C6D606A321
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 17:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57C6D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uFeNmPpG
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38acbc73b74so3623684eec.0
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 09:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798218217; x=1798823017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tSPintOZK0AokWbMTa8lBaDyjNJtJ9kyQ1cYoCeVfaE=;
        b=uFeNmPpG6fSd4V+l/Zq21MQvO1GM944b3VH8UX34zv/kYtD66J1K5MvJa65tqRUq4t
         VFqexescP06dfJZaTf+7wD9Z5q3RdMdlAOBE/HUpxyR/cR94KSHflK/3PtQjfRnkOYYH
         fdNd2ObCzpWnfnTzrqQDBMqUKk7jDlUmtIF1sgkiCgetLtRGy8tVVsBd6vMm+DGAAaxT
         FYgSEXT+V+UyhIUz52Vqgtte+LpBpfjc8F4Pjig5RAdloCyENprbhMfuRBns8CIIfdw1
         1yT0ObdV4FlHIO8ep2qeUV1o/kiM8LsWQ29l7I+sxRZ7M8uUKlV8PgCI1eqU80RGeTz/
         9xXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218217; x=1798823017;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tSPintOZK0AokWbMTa8lBaDyjNJtJ9kyQ1cYoCeVfaE=;
        b=o/SC5tRELsJvYjfZvZuiq/3fs9C0XWX4Vfo/MWKvFELWPE3Vd+8N4s7S6F7SCfZQAv
         /HtUVvOA/Y7sZlWT+y4TQoPR+cgF2rXpqwfLdiKzqRQeTYiYMHzjCvLAuVwJC4Y4ABrq
         7R/b84so2sZvvbO44MMgSTpas/hP9tQvcA0AWx9JMamsOUuqZ5aAYXnmSIzNwf3wnEi8
         ydvyRowVgVsY4GM92mOa0LFqQRNqSFbMm4rf4WT9VRvClnHoqeQN9xfkQKU7UrmpOVI7
         rXX9T82IBx3ts6OHNqpJhGZ3+EvPkyZJ4+wmStysDcnmo9NRVj4TxpbX5Jgl8tZRAysl
         oXMQ==
X-Gm-Message-State: AB4q+uEKfRDhG3tcnCJJrzd+MwAlvhAxPr1W81i68zxwYJqHIGIwN/US
	MxMh+2E+C4gFeqmqGT/g2lofBXYhvI5FxROTXJN0RARRk4PzbufvX5c=
X-Gm-Gg: AZFdTZeieYbHUuum5RmgHtDsG5WoTG2Pw+jq1MAjUI1qwurnL+6dPEoiLpHY0FnCnSI
	VIZnT3O76tZt51Er6MTRm5BOohti4xe/pP2npiepCaDsmbRBH1tXy6qGZGaVEmxrP17dnGaw77K
	iqsopQKOk1JcmG9IsT7Sa7RiB69LAE1GfwTv+TDZBaP/cN0i7Hzr3gSeyKl0hCmOQFFmW7WKRYi
	CRyaUq/UZQmA6bjDfr0cEUw/RC4TMnXwTpbasBrxK6yFTDIvWCeFpq6/7dOsFwRlvlOY0Us3M0G
	HVhQNxhZp8BQO5bJ93diBGPkk2LMciFCPfL41HmcD7xKjyxiqLc9i1374Vt0iKUcNi8a0bUuF+n
	WIWskYgiEkn7+rQPyv2eFQ7uXKlWNmBhgjhuIn4Z09c+q8PnyQnlsP2OLpS5+80dQ/LByd6a6NW
	Y9u4zDN3gE+eWc6Mk9pAc195Rt7rj7IThAEsYchVFdWsFgykn5IWoomB2oXMkvAVmryuuL5/Hey
	hugFV8T3891GTLKpMunzKZF7EiEViUvkNLbvR7cZy5IE85F3uxycbAWhV+ig7hx8zhW5r7qnDPf
	r/shYkfrwGJ5/LjhEC8cEksmWu1av8COPOTrGduyIOHC8MmZVunGyTw0mfQ=
X-Received: by 2002:a05:693c:2202:20b0:38a:b07b:555 with SMTP id 5a478bee46e88-38ad4a4976bmr14236964eec.4.1798218217400;
        Fri, 25 Dec 2026 09:03:37 -0800 (PST)
Received: from localhost.localdomain ([144.90.86.58])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm31302827eec.16.2026.12.25.09.03.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:03:37 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	Neill Kapron <nkapron@google.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] usb: gadget: f_printer: return the read request to the free list on disable
Date: Fri, 25 Dec 2026 19:03:35 +0200
Message-Id: <20261225170335.1019-3-zeroxjacks@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225170335.1019-1-zeroxjacks@gmail.com>
References: <20261225170335.1019-1-zeroxjacks@gmail.com>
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

printer_read() holds a request that is on no list while it copies to
userspace: it takes dev->current_rx_req into a local and clears the
device pointer, or takes a request off rx_buffers.  If the interface
goes away during the copy, the reader jumps to out_disabled with that
request still in the local, and printer_func_unbind() frees only the
requests it finds on a list.  The request and its buffer are lost, and
after q_len of them rx_reqs stays empty: setup_rx_reqs() has nothing to
queue, rx_complete() has nothing to complete, and reads stop returning
data.

Put the request back on rx_reqs at both places that can leave with it
held: after the wait on rx_wait, where the request taken from
dev->current_rx_req sits in a local, and in the copy loop.

This is a separate defect from the one fixed by the previous commit and
not a regression from it; both are the same pattern, a request held in
a local while dev->lock is dropped.

Fixes: e587a7633dfe ("usb: gadget: printer: fix races against disable")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>
---
 drivers/usb/gadget/function/f_printer.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index cafad1d..cce3d76 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -495,8 +495,11 @@ printer_read(struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 				(likely(!list_empty(&dev->rx_buffers)) ||
 				 unlikely(dev->interface < 0)));
 		spin_lock_irqsave(&dev->lock, flags);
-		if (dev->interface < 0)
+		if (dev->interface < 0) {
+			if (current_rx_req)
+				list_add(&current_rx_req->list, &dev->rx_reqs);
 			goto out_disabled;
+		}
 	}
 
 	/* We have data to return then copy it to the caller's buffer.*/
@@ -542,8 +545,11 @@ printer_read(struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 			return -EAGAIN;
 		}
 
-		if (dev->interface < 0)
+		if (dev->interface < 0) {
+			if (current_rx_req)
+				list_add(&current_rx_req->list, &dev->rx_reqs);
 			goto out_disabled;
+		}
 
 		if (!copied) {
 			dev->current_rx_req = current_rx_req;
-- 
2.34.1

