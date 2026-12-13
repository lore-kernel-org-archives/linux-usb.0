Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159209;
	b=yjpaIhG+pI1nm2JMWf9ZFiLOlx5OSlS/RyI+9r33gFcMEQzMzH6qgImxt3g+Efzptw1r
	 1VoRb+e/AlmZcKRDKFhVXAxIpoFlor/Ms5Uc1gmdrRB5waDvbPdSnLIwsqRSzrdmEc76x
	 xF9EI5SK9OqHfpvvYfqHaQV+JrZJYiTbYXTzW9IQv6pMibWrt5uSO34AVgQtxTzh9NFxD
	 pCbtSoowtEofHC0wNcKdiETw91M09DKKObUScJN1ILP0Mlbu9w/Tehcbdmlkk9S2X9/iR
	 iVPgnuHibtqGVS/0rWisHKYUfXM33cAC3FBYzGnur5rC+BGzoN5QZBbgUdY2F75zXvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OlXCbY+FuvVoePRUjrwx81IaXcZZwZNzeEOA2jM4wDw=;
	b=xaEqZZvAlG+mkoMppZenBjV9GX4QU+NuvGjGX4OMpH1kbxGkiQaIiqvNKFx82Ox9le2U
	 oBF4cl6XYNXac15J2uax04YmDrTta3ZcP0/PNcVrOWCdiWk4cvXt9otyGctwcZg0Q7/V9
	 9haCTn9PxFXsxeTpAMaCanvKE8ijgWXwLjgXAo96END43eMskyG5bhb7odkUbz31rlZbA
	 Jq+IGLdUnqPjMjauY9sjqSe7SwvKLmXd9J6iPev7r0zFAlFrNTL+01+IR+2O/9S1OLLxZ
	 O3NXPUbmsSMeV8SVmBUPJRgBa1fTEGvVXKyVttfXplsM5ignrfz65aBjhe2CrAwaAkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RNgNFphn;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D798606A329
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 10:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D798606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RNgNFphn
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38431138772so3289388eec.1
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 02:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159208; x=1797764008; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OlXCbY+FuvVoePRUjrwx81IaXcZZwZNzeEOA2jM4wDw=;
        b=RNgNFphn5/ZpA0F+SgOqghj+t2gtURtsqpWDnSD9j7WWyZTkPWdQ/0RZbUN8PmxNv8
         OcL8OaY3aLMR2fb1GdidKy1biAXZDdQeexnXGe4l8DxOLHBbfuy94cPnWfnOx6uO2wm4
         D4DBAyCUx3CGPHVSWNtvxkCs4Hhdyzq3e54ZpjkeZWJD7w28/E27DyfX7BeJPLhRcQv+
         Z0j1fyh++rMEfAvhTop4sRW/8OkWjsx0952VEpGcwu7fk1qVxPui0ppWdV9/I5i2CC1p
         uuNy5Yach7mf9hIiZRH+ORly2C16KILy3hdqRvDcUvZGUYVE9KqzCbJboDNEGvvFZsN3
         ilRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159208; x=1797764008;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OlXCbY+FuvVoePRUjrwx81IaXcZZwZNzeEOA2jM4wDw=;
        b=XibsrFKWwHlL7bsBieDavJJBVAlLbF//zZJq7CAuJrFu+koz8xbwgmT7VbWcA6hwiI
         5s2dT7XfRfS3l1QsPOtGsginhZdxMObruRk6NPskQMr2cpgq1TbORhykjdnCPNvJa9Vh
         I0kRajAK9uOwGwMfh4rd4cQee0h4crlyI1g0v1mNuYQ6JWu7G0gRbRTfebTx5fOav8uG
         Ye+m5iTyzSuksDJNbcTUyLXTqTOxUe6sJQeNBdbPnPViYd9WW4O58B66gyCwXbQST+yx
         NOLtdR0lt543eP2uMj7N05G+yEE1vffme9gBlLPGJX9eXMP4OuYp3+A6ElcTWovoCXSs
         GPNg==
X-Gm-Message-State: AB4q+uFAgPNIxUILuSQC6P9m6/1MyZ5hfhjkZWEuea83OzNFKuwcZfHB
	unuha5+cZyF19syGR7PBQYESqiBgS7KKAkdOYvVwR2cKd4vVJZQZJnWl
X-Gm-Gg: AZFdTZeiI+moG5w7YtQN4HhIHcwvl/2Z5HwZ4Uh8HSQ7QaOH4cnei+vbpiFfgFJGKh8
	qK7t//0K0TEENfNcw2YYQUQhA6vf+msg9QHatH1ktBbTdC5DeQnp6/LxUsg0pB4+3vdDLtHIaLC
	n+kZt11zK172X9l+uBVKuc8Ejjc3jA4P4cX4diow9TOwINmyqx7fVPXWsddcHGhYKB+t8pVcBqP
	azwEmNWd6dvkdpieORCuJ6jqwhVsFVny3j+uKLfSPLKra3yzhUag76FY4jOO/eulkGxgkQjqcGh
	UDphc3USioUelcNNsu0Rvf0/RPCyvRP28/Pccz6hcu5IudHjVqVEjXVG6vv0MnF6k6tGTFbaahL
	3OQ2XiJpjl3rJHAa/wtUL9ANcgIyyrHSh7lHtGBhi/7wu760rC4OL3nc6xNT3rOa5FLTc3oViZS
	6wyLs7Nhz9ab2QgQ0Aw9aETFeqWWhpQGo6IcSx8cATPykUprazZEmkHrurrTiZfN7ECvya0g+9L
	BrGOqqKbgy6GDeRBqEtnSvd48SaBRMw0p9LIOjLLxdJU3E0mciwz+29/Uh0k8OmOTth8tRLs+Ky
	4uraCXSwL0IGj+QmNqB+gUBuHq9NawhO/WUwvJRd
X-Received: by 2002:a05:7301:3807:b0:387:5b34:9388 with SMTP id 5a478bee46e88-389f644eabdmr4696354eec.40.1797159208265;
        Sun, 13 Dec 2026 02:53:28 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm25738386eec.15.2026.12.13.02.53.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:53:27 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	nkapron@google.com,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: gadget: f_ncm: reject a max_segment_size too small for an Ethernet header
Date: Sun, 13 Dec 2026 10:53:07 +0000
Message-ID: <20261213105307.238479-1-vineet789thakran@gmail.com>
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

ncm_opts_max_segment_size_store() only checks the upper limit of the
value written to max_segment_size. When the function binds for the
first time, ncm_bind() sets the MTU of the network device to
max_segment_size - ETH_HLEN, without going through the MTU range
checks of the network core. A max_segment_size below ETH_HLEN makes
that subtraction negative, and the MTU wraps to a value close to
UINT_MAX; a max_segment_size just above it gives an MTU below the
minimum that the u_ether network device accepts.

Reject a max_segment_size that would give an MTU below the minimum MTU
of the network device.

Fixes: 1900daeefd3e ("usb: gadget: ncm: Add support to update wMaxSegmentSize via configfs")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Tested in QEMU (arm64, KASAN) with dummy_hcd: before this patch,
    writing 0 to max_segment_size is accepted and usb0 gets an MTU of
    4294967282 after bind; with it, 0 and 27 are rejected with -EINVAL,
    and 28 is accepted and gives an MTU of 14.

 drivers/usb/gadget/function/f_ncm.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/function/f_ncm.c b/drivers/usb/gadget/function/f_ncm.c
index 247a7fa41e37..db7f92b4efd6 100644
--- a/drivers/usb/gadget/function/f_ncm.c
+++ b/drivers/usb/gadget/function/f_ncm.c
@@ -1676,7 +1676,8 @@ static ssize_t ncm_opts_max_segment_size_store(struct config_item *item,
 	if (ret)
 		goto out;
 
-	if (segment_size > MAX_DATAGRAM_SIZE) {
+	if (segment_size < ETH_HLEN + opts->net->min_mtu ||
+	    segment_size > MAX_DATAGRAM_SIZE) {
 		ret = -EINVAL;
 		goto out;
 	}

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

