Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004825;
	b=ypyve55W20DRjGjz78k/8QsW6cr9vjAFijMRttrgcxmRmnVT+DvB6zYLPFhwLmJ1/H30
	 CB6mI5goaK3xesrSFDBqwtFDJBSumYmPZ0Wd4BMBylA7rcty3BrvzwP0ia3NHv1YS597x
	 3BTbeSYa+8MFiCg5Lk9a/uhFIGPWyi7T1FVSTZVE4qpozoZBD8mzdjPQuLnYTxHedpQ+0
	 tLV6scADV9lPuRhm9pUEtp+rEndmWK5tiSDpkgckIYrraYZreDYz8DoxOE5Y907cnifaq
	 XQMyJDA01t7VCqfE0mSdgGk18D/KrvS/6LwbFV3HVDEQkopIkDXvsN9jcNICPWMr6vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z9NkhEVR1lz/Wj2OUx3kPvNMM3tYDNlOagntXlLFpjE=;
	b=NCTzMOWEaAUC/iVJhfpu9Nqmc5ys/bANBgX58GpXSNk9rz1XDmwY/+nVdst6EEUAsvP+
	 rLRoXM3Bf8vDrHaW0qUFJ38Pp9n/WfCoiZFQvkShMyDUv85loyPJkBMFgx0r6a5Eqg8fy
	 FFEAdFOtcPObBGoGAu76RKJCle5+1ZhYYNo7psa/kQ8LosQyHEkTsb9hv9LkcJwxKBECT
	 G0fCsoVBweBtlgO6Y5+Q7dwPIDb8hJzjvicjg7bBObysGUtdmU3zZDdHlv2zciSA56Sb7
	 rD/ncp9r3pUhroBaKmDDgLhZSwOY1VD1iideofVV3+BRqbdVFpvR9SN4SIiPsq93LLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CsgtCQFM;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C020B606A32D
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C020B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CsgtCQFM
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1069220c88.0
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 08:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797004824; x=1797609624; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z9NkhEVR1lz/Wj2OUx3kPvNMM3tYDNlOagntXlLFpjE=;
        b=CsgtCQFMdruN4YiSJFryBGl+PoTaatsjha5GJFusgE4l4qVMQH5AHMTkmeVxxw1U8c
         VWRqmTT834xjHJLa5NiKuan8xkVqyWXKCsteuNOd0WithfchdKcglUevQ3CcOWPMrx/H
         qDupGLuIKVT7mngA3NGVXrO2+FuHrvyFE7yYGbgO4EvA1mRebJwaJqlqHS+PrkP44dpt
         BYOP4cHpjGAB43uF7GNI/BKrqA+AaSb8CWva8W8Cyk+4LhsYP4oHAMEbHWoO59v+weNa
         sydzU+G1Q9Allk0iC1Eg1UwmxfJdyUgw5sMMyJB778GxS6PvrkChCR+pyyswE+41iI/j
         NdWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004824; x=1797609624;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z9NkhEVR1lz/Wj2OUx3kPvNMM3tYDNlOagntXlLFpjE=;
        b=0jdaq45znxLA8sPyAB3GpXScoMQy0s/tyuL9KavarMEoSCspom8zZs5R44SnVnhIRL
         VQO7durqQAseD3JCVwcFJ2ZiXg3p0M3bbGnZjweYtfGzUWK9mbBhSv0nafdrydBxDhPC
         xsrpKGUf/ou1wkZIQ9w7Zvi/UGjjipyfzXIU+5ZlNMzkQwxe26drd0r1YndssgdnVs+P
         /0rzI+tuG4i+fTOUnu4whj4IMnbYyPWGFL0lpw2/ZLd22OPk8exI0NNKj2mJAlr7pbDH
         y4HJm3EQXRdsa3gLnAJAtjFWJVH3/K+ngWy/IZ7kllS/SdbMtidV6J3MSpZu3/iAOHDX
         OR3g==
X-Forwarded-Encrypted: i=1; AL+hErHxlRg9gijDvk202IScB2axSJvjs8xo2zPjDcAUM80SVC24I6Lqp9WgiDRtMfC+A2FRIQoejrKHGOU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IrsPvACBiWgem5YabuVWfXCOpsfM6PXNkLH6Zzz+0xjYQkZ7l
	T9J2rVV3x/MkcA6ctHxWIoykkbKGs5Z/FFtOYD0K77qUVkf5eJ/5ooHH
X-Gm-Gg: AZFdTZeVwWfn3xEbORqDT1Q+rL9WMWf46rNKcc27MUf2iwXSk6r6bckaIt9hXqyt7fK
	+hrbcXbwRosHBcVN6T93xtBU3m41LuGgv/4LYDA8ZhnM7Kg6heKkiQkRc88b3rpKlxuBg8zzUW5
	Jnt0D8lPlleMTe4Y0NCL3U7lWGrDBRVid6eNITllYRgPXDDCST8Xq8IWYBJ5c+sfhW075MKycND
	Y6C2j1x+B9o/Z0Ezq36x8h4q5liCxHMmCUtA0ugODf7QsHpjrjFL2ERgcz3UTTVIeJvLmX+10VA
	P7Uh+76JUUJ5ci/gHgt9BRMNLdpKI9OEA5aHF2lVVaDaSp12JeInuSgjKxu5RRqdL+IFBU6G/cJ
	fQEUiVD4SwxRmoh5OH4m2M8Jx25ob/488JonOK5f/fBz6z3JwdiViRoR9XVUMm+ZfsgoUc2HLXA
	OXzZC0WWyKPz45PgRlw5+XvjvpZG+ljvjq237EqM8tpEHp6ZOZq2hidSolnBC11DooPFImZyK6S
	ABrY+pD4T3o7JcgmbZkySS5/mLHLlnbCdeCGIU9uoiknX4DnhZjdmh/1NDZeKVjgFAEs8ptHMDF
	+OBECY+8pZynq7utY0ZHDZz3BSU98gfVXh1odojY+lqknCfc/DDaUXoK8seSXiNZ2aZFao+e674
	RT5EKyonxItr3sjiUFZ6MGYuSz4dW/9x7AzwOi9afKJahQiA=
X-Received: by 2002:a05:7023:c9d0:20b0:1b5:bcb7:2176 with SMTP id a92af1059eb24-1b614dba878mr2367414c88.16.1797004823687;
        Fri, 11 Dec 2026 08:00:23 -0800 (PST)
Received: from localhost.localdomain ([2406:b400:d4:4a7a:d067:9627:5145:df6c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c276c1sm6921204c88.9.2026.12.11.08.00.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:00:23 -0800 (PST)
From: Torra Sowmya <sowmyatorra@gmail.com>
To: mathias.nyman@intel.com,
	gregkh@linuxfoundation.org
Cc: baolu.lu@linux.intel.com,
	linux-usb@vger.kernel.org
Subject: [PATCH] usb: xhci: Guard DbC trace events with CONFIG_USB_XHCI_DBGCAP
Date: Fri, 11 Dec 2026 21:29:46 +0530
Message-ID: <20261211155946.35795-1-sowmyatorra@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Commit dfba2174dc42 ("usb: xhci: Add DbC support in xHCI driver")
added seven DbC trace events without configuration guards, although
their callers are built only when CONFIG_USB_XHCI_DBGCAP is enabled.
With DbC disabled, these events generate unused code and data.

Move the DbC request event class and its four events alongside the
other three DbC events so all seven share a single
CONFIG_USB_XHCI_DBGCAP guard.

With the tested x86-64 configuration and DbC disabled, size reports
a reduction of 4663 bytes in xhci-trace.o: 2047 bytes in text and
2616 bytes in data.

Fixes: dfba2174dc42 ("usb: xhci: Add DbC support in xHCI driver")
Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>
---
 drivers/usb/host/xhci-trace.h | 90 ++++++++++++++++++-----------------
 1 file changed, 47 insertions(+), 43 deletions(-)

diff --git a/drivers/usb/host/xhci-trace.h b/drivers/usb/host/xhci-trace.h
index 724cba2dbb78..0471ca916a2e 100644
--- a/drivers/usb/host/xhci-trace.h
+++ b/drivers/usb/host/xhci-trace.h
@@ -144,6 +144,7 @@ DEFINE_EVENT(xhci_log_trb, xhci_queue_trb,
 
 );
 
+#ifdef CONFIG_USB_XHCI_DBGCAP
 DEFINE_EVENT(xhci_log_trb, xhci_dbc_handle_event,
 	TP_PROTO(struct xhci_ring *ring, struct xhci_generic_trb *trb, dma_addr_t dma),
 	TP_ARGS(ring, trb, dma)
@@ -159,6 +160,52 @@ DEFINE_EVENT(xhci_log_trb, xhci_dbc_gadget_ep_queue,
 	TP_ARGS(ring, trb, dma)
 );
 
+DECLARE_EVENT_CLASS(xhci_dbc_log_request,
+	TP_PROTO(struct dbc_request *req),
+	TP_ARGS(req),
+	TP_STRUCT__entry(
+		__field(struct dbc_request *, req)
+		__field(bool, dir)
+		__field(unsigned int, actual)
+		__field(unsigned int, length)
+		__field(int, status)
+	),
+	TP_fast_assign(
+		__entry->req = req;
+		__entry->dir = req->direction;
+		__entry->actual = req->actual;
+		__entry->length = req->length;
+		__entry->status = req->status;
+	),
+	TP_printk("%s: req %p length %u/%u ==> %d",
+		__entry->dir ? "bulk-in" : "bulk-out",
+		__entry->req, __entry->actual,
+		__entry->length, __entry->status
+	)
+);
+
+DEFINE_EVENT(xhci_dbc_log_request, xhci_dbc_alloc_request,
+	TP_PROTO(struct dbc_request *req),
+	TP_ARGS(req)
+);
+
+DEFINE_EVENT(xhci_dbc_log_request, xhci_dbc_free_request,
+	TP_PROTO(struct dbc_request *req),
+	TP_ARGS(req)
+);
+
+DEFINE_EVENT(xhci_dbc_log_request, xhci_dbc_queue_request,
+	TP_PROTO(struct dbc_request *req),
+	TP_ARGS(req)
+);
+
+DEFINE_EVENT(xhci_dbc_log_request, xhci_dbc_giveback_request,
+	TP_PROTO(struct dbc_request *req),
+	TP_ARGS(req)
+);
+
+#endif
+
 DECLARE_EVENT_CLASS(xhci_log_free_virt_dev,
 	TP_PROTO(struct xhci_virt_device *vdev),
 	TP_ARGS(vdev),
@@ -596,49 +643,6 @@ DEFINE_EVENT(xhci_log_doorbell, xhci_ring_host_doorbell,
 	     TP_ARGS(slot, doorbell)
 );
 
-DECLARE_EVENT_CLASS(xhci_dbc_log_request,
-	TP_PROTO(struct dbc_request *req),
-	TP_ARGS(req),
-	TP_STRUCT__entry(
-		__field(struct dbc_request *, req)
-		__field(bool, dir)
-		__field(unsigned int, actual)
-		__field(unsigned int, length)
-		__field(int, status)
-	),
-	TP_fast_assign(
-		__entry->req = req;
-		__entry->dir = req->direction;
-		__entry->actual = req->actual;
-		__entry->length = req->length;
-		__entry->status = req->status;
-	),
-	TP_printk("%s: req %p length %u/%u ==> %d",
-		__entry->dir ? "bulk-in" : "bulk-out",
-		__entry->req, __entry->actual,
-		__entry->length, __entry->status
-	)
-);
-
-DEFINE_EVENT(xhci_dbc_log_request, xhci_dbc_alloc_request,
-	TP_PROTO(struct dbc_request *req),
-	TP_ARGS(req)
-);
-
-DEFINE_EVENT(xhci_dbc_log_request, xhci_dbc_free_request,
-	TP_PROTO(struct dbc_request *req),
-	TP_ARGS(req)
-);
-
-DEFINE_EVENT(xhci_dbc_log_request, xhci_dbc_queue_request,
-	TP_PROTO(struct dbc_request *req),
-	TP_ARGS(req)
-);
-
-DEFINE_EVENT(xhci_dbc_log_request, xhci_dbc_giveback_request,
-	TP_PROTO(struct dbc_request *req),
-	TP_ARGS(req)
-);
 #endif /* __XHCI_TRACE_H */
 
 /* this part must be outside header guard */
-- 
2.47.3

