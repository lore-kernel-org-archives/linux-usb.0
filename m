Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572268;
	b=JAq/6aWRAdM6iIiFE5R+5HU0YWCR/DI4rY3ivRt6Kqj2HtnN2S8fU+rOUypbCbc4GUFN
	 qDtDDo1fWt/CW6DhLy6ebfuoA8I4muvw/OHYARmdb/qMqlTJoVAgDO2z2ECFtNLvnD8Hp
	 h5A1oJtznl02cQ/xjjrF0NHVl5M9KhZTBz4xA4jvWVwaz6ZNRE9o4LPCwVDjaNANnxwlk
	 KeBtd/dlTwi/qghvrH+c80a7cJpGNRSq6Rvn6cXhrBHo/5gw48uXagVwrLZY3aS0gMIox
	 K3ZkvUU5HdtnyGBonNHWyy285e5MQtkk6FMUfVQkTtX4khS57TklmlwibgAOweyo95A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=au7hAl6iUmBo7K5nFdPSYUejjXAwyejI7eviVI+kjTc=;
	b=pxmzHWEhbqLc6mVEZwjR64WfeQ3O8DL/lO4POXbBMApzq22XPbUcCZFsrRGj00CXgs0l
	 KdSay6h0vn7Js54KVPrnz1KBtENGA1zrYL1ZpEj7laVnImDLc7+3/60wCPmrSYPpuaWyG
	 t8RF5WDjyPOykfCzHDw3AHt8nhjG++m1t0M6jKMY7EpOrLtYk2pj1uxSXxmzcHCv0e6dM
	 XsZ4dKW72DpGqAIfDcGYe0u6EBN0J/d0UaoRN01zTMxd77SY3ImOyCPl4gPwGZ5xNJ9Yo
	 1KPZPHVemsRm8XCNUbt1zLLNO1fdEZAJQ1DyZZSnQVEnp4FlVMUWM7NN4lRyAZUQHTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nz9EYVr+;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EDC0606A31F
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 19:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EDC0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nz9EYVr+
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so3696355f8f.0
        for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 11:24:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572267; x=1799177067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=au7hAl6iUmBo7K5nFdPSYUejjXAwyejI7eviVI+kjTc=;
        b=Nz9EYVr+lMVuj8nH0gD/9I24oRR+TAsEQe7IH9+PrWUXHI/NlduOKPhs10z2mAYyMO
         se0DevjLqBWg+o0Lmx2DeVK8w6kuBcZ5aoC+VBAcoc/hW7jbjG2FnUzOnpFpPPGArplO
         ALBtzFlxjyeAxll7WI/NkArri/o055dzyv8uV0YeydOQcwHG/HmwJEHUe0cdSjPetjBQ
         sa1fOqLfRDCflLTRHv9Q4a5RJGw+5o2jnhUikB7hb8IC1VZPVhjiLysUs1FB+qz38gkU
         0cxk5WNBhFEqB21Yi4T6r9pGryznGH4ze/nc00hiw4C8/vgxm6IOw/Ui9IqrsdszlolA
         EWCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572267; x=1799177067;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=au7hAl6iUmBo7K5nFdPSYUejjXAwyejI7eviVI+kjTc=;
        b=nmkVopb5c/AfTg3f1oLCVi9FN9MWiU4qbvuTvsnLmPbnHI1L1naGWXIy6ASk0yC1Cl
         Xi7cfJ9SDrg0lUTb610QevnbJcN0jpce/YrhNSFlpYeVCHX4FR2DxEavN2uWqrt09zn+
         +zTsjcsLG8hMLU41m5Otdc03u6GWSkQPMHU0W/nzGJqv5IaifM5YtE4n/8JUXSvLNIbS
         cf+cM49YCHgOj2DXSv0b05Oz99f3JczEAycl5aIMfhrwQMu/ymwJ+sAJ+g5XDRPgHgiK
         AWLaNGmsXP46ZzWWr/tICztXJGSWhQQxTCxbaxYQCmiVUZuI0WyyMfbAUO+pAHuMoPSS
         5zIA==
X-Gm-Message-State: AB4q+uH7hwVqi4A0Fcvro14sh0iKF7VG9DGf21o2HAp62lFN6SQr8nSX
	D4kycx5wDGlFr/+tBvpAP5XyJVixnvypDnNOQCPxB5+5N1kHF3cfHzxsKSPLeAyw
X-Gm-Gg: AZFdTZfHpnVIk8p95jvIgLtyV3hte+sy7ozPeLKHVl3AOKowfSjethhXxuGbXc+f+k4
	spVi2G7foNtYK8pb3QmBarjCoNA3yi1k+y3JH1XTr8vxzRw3vl0p+eoCO0kR7uoMLI1tB0wMMFx
	JoiQnl7DO2DxxQf7o21qqdaQ5LBfzl2wK0bk/8CPFlnJpzylcIyy2t5tZ5bHMDeFJy01Uy2waAC
	3Us4w8a6B0Zx7KpohL1giA+8q+TwZnSif/PPq1hUVb1LeJLCZQdzEXiEF31knM78oxXQ65BWsXm
	xuX8oaF4urEMEjSKP/nvsDCq9pjKA6Bn9qU+fQlpS8B4UYEs31leoWD5EA3t2yQQ9gn2B8bAf7P
	ZWogwJOTKUJpPMSPwMLcENhNbNhyuOxWNKYZBK3KJxQhEyVn/N3cWtryOMm684UPQ8rZqrYcS6z
	VQeWLVZuMgHqGo+LiLEf8opJWGL5fPNp/gc6drRQt+Ui0gTffJQVRnYsuqPZu2ps2RfiJUSmgKs
	4rPJ5kua2jgED1yZez8k9ff69GAM5qNXJCg+lVJfI+tYupyFYEqp83maB8fiSxglyUcNEZkLFBp
	IAdMe2QkcTnW+4XVps/NmVAlGLp0zziIz67cP7qW0R716OUtSexTUS40hjkGdxeLjDXQ6IeLMq9
	PCBpzjA==
X-Received: by 2002:a5d:59c9:0:b0:4f1:5800:1d13 with SMTP id ffacd0b85a97d-4f158001fe2mr20409655f8f.31.1798572266799;
        Tue, 29 Dec 2026 11:24:26 -0800 (PST)
Received: from WIN-NVB4FUP3IQT.localdomain ([146.70.161.185])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13f133095sm33091407f8f.14.2026.12.29.11.24.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:24:25 -0800 (PST)
From: =?UTF-8?q?Mateusz=20P=C5=82echa?= <mateusz.plecha.pl@gmail.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org
Subject: [PATCH] usb: gadget: uvc: fix ConfigFS frame interval allocation size
Date: Tue, 29 Dec 2026 20:24:13 +0100
Message-ID: <20261229192413.711-1-mateusz.plecha.pl@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

__uvcg_cnt_strm() uses sizeof(frm->dw_frame_interval) (the pointer
size) instead of sizeof(*frm->dw_frame_interval) (the u32 element
size) when sizing the backing buffer for ConfigFS streaming
descriptors. On 64-bit kernels this requests four extra bytes per
interval in each linked class backing buffer; on 32-bit kernels both
sizes are four bytes.

Use sizeof(*frm->dw_frame_interval), matching __uvcg_fill_strm()
when copying the intervals. This avoids unused tail space in the
backing allocation without changing descriptor bytes or lengths.

Validation: x86-64, ARM64, and ARMv7 UVC builds passed. Isolated
userspace A/B tests on extracted count/fill logic (not a live gadget
run) produced identical descriptor bytes and lengths; ARM tests ran
under QEMU. The code diff passes checkpatch.pl.

Fixes: 46919a23ee87 ("usb: gadget: uvc: configfs support in uvc function")
Signed-off-by: Mateusz Płecha <mateusz.plecha.pl@gmail.com>
---
 drivers/usb/gadget/function/uvc_configfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/function/uvc_configfs.c b/drivers/usb/gadget/function/uvc_configfs.c
index 8a54a227a770a..08231756f7c3b 100644
--- a/drivers/usb/gadget/function/uvc_configfs.c
+++ b/drivers/usb/gadget/function/uvc_configfs.c
@@ -3108,7 +3108,7 @@ static int __uvcg_cnt_strm(void *priv1, void *priv2, void *priv3, int n,
 	break;
 	case UVCG_FRAME: {
 		struct uvcg_frame *frm = priv1;
-		int sz = sizeof(frm->dw_frame_interval);
+		int sz = sizeof(*frm->dw_frame_interval);
 
 		*size += sizeof(frm->frame);
 		/*

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.47.3

