Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146562;
	b=J63gIdZ3KdswcfByqVAHtevBUJOtOSozDn7tUrRk/Yf3E52GBeJbKx3oenLbAOzFn23c
	 QKLjUg/aTnnul3gKZYIgFGfiVu3hjoPJD6P9ZopvP146kc9mQmThgg2Z5nZQ+3WV+qbh+
	 D5rP/3z2TdEyq3qfVIubg3OhWp9tZTwAoD40KEjpvc68kzYbENfA2y3RcbDt0Z0tFz90c
	 63E3emS+o7rYMiaThDWdWHqpn35oHPy9LGwmNYnxJynxHsubA8CV3pLLgPzjkcZyhPOsf
	 jfFFnQ4cFm7dt7KfyUa2h15KmtJEvD6YKqk0HFWTWTSBTHlss1Hhlx1GDKPdsZuCC0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146562;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HBV2qIIvNDmpDbaE5rFwWgcFQc4XBCXsAwgM3VuLIRs=;
	b=iM92PbVjRZDGGs1OEISy8D9g8T3degeZLcPFj3md9OqkhY7OvEC7gBnZz5Uid+pp0mvv
	 3RJAHoqq6q3Qk7bLeM1M6kPRmAzGBOlaRgg7LvaytrreVLaoe+fPddma/yhThs1dEJzs6
	 NlPIBDOp99tgl7TovrbkODZrgnmm+535j5s5p6jI/DREYHAmGhegsJn0RA/DHn5sTOHMr
	 sJDMYVj0RWQ/1lfRioheaI5e2RfbiadMlfO9DcxO0t/Gx+t/tVlwp6Ef8J61PK3836SGl
	 P+GdPm2ESiJy3EJGxOYhVBP1H7mkNBSOvVQVBMDRjNYr8rZzK+L0K3rcc6pB+BGRQeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="HVKu/yMA";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oil5NRrx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D762B606A331
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 17:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D762B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HVKu/yMA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oil5NRrx
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6mnc085556
	for <linux-usb@vger.kernel.org>; Tue, 1 Dec 2026 17:36:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=HBV2qIIvNDm
	pDbaE5rFwWgcFQc4XBCXsAwgM3VuLIRs=; b=HVKu/yMA2pGPuNJQjuRYPcTJ1o0
	hvKiHLAU8IJwc/+xzAR9okGEZWeeTzcaBy4IrnK4XmxZFLCXm4MuOdPMivMJr2NL
	EpWCfC1+vaHo58EAXv6zaxs8fTNXaqY9EKVi7FFYiBonmpwHEO5l51oi6x2t206V
	wrwAFO2LMZ12HfPjUu6MVnUcqQHSobf5p4kjKkABA456QG+WqllrPhGnv/kIvRmC
	BLg02oWJ5Bijy7xU9h5s8+Hzjd8zKyfq5v8W1+Klx0E8VKEX6lL6mBGgmzNgVRvs
	OanEJKEkkxm81sPfRd4UHC2ofg0rpqvSDD9++albI0x9xkI564teXLKG/eA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw79qje-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 17:36:00 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99064f8c7efso5584050241.2
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 09:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796146560; x=1796751360; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HBV2qIIvNDmpDbaE5rFwWgcFQc4XBCXsAwgM3VuLIRs=;
        b=Oil5NRrxhuWYwlySuPHbYkiDj6Ma6tlogJI7xQ11XxlE9jFU+WdMUbx8F5Cc4zjcpF
         oxGV0FlsgoZTuVVGxz9x0RCAh4KshvTq5FTQ4wah9dp5Cs6HNtZ1YmSr9YbB448BDb8J
         2XBNiy8tdP72I5npPfXxrEtWeXkEEiAasBiN7ekISgAmFsjQDyrjr1ddaiib5zv7jylP
         lA/7toxXh+m1BPxeqMB7jGk8C8fRcLKUgoC7wNfIacuMtgtDlsW3bE5o5GKCegXsY9r6
         iCi6ETjwUfBDWdbeMDi72gQzP0Ah+i4eugO8XYvg1BWYVrmgt13epIg+Pkj88x+CLkNN
         Nr8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146560; x=1796751360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HBV2qIIvNDmpDbaE5rFwWgcFQc4XBCXsAwgM3VuLIRs=;
        b=bAgpOSCX96bb0Y+QmcYEeTMONoeqxpwwiLEkAtFJHbQsCtfX6HgM2HgSAmCa1fsV5Y
         6GnDC2xsGCbH5h9Z0VWA2dhS5iiG8EWr0upj1CLwShBx4aHDK2fDl93xvfRdwr7yPVw9
         XPbbxEoZWrZiaqALAfODX0gH6edzeRHmFnFXjOf3IjKqdPVb8VgnPFPlVGNrKte8F4r/
         mjOx+T7mxW88ospR3IizrpeqfxNKoOVMLNnbfyLZ6QqSbUSFUCsq73RWP0Gtfe1hpWEZ
         eNS9Gl2syPifI8kpNRLEEyJZIMjrTJmP4fl/+P0b8XiOj2noztE+QJ/HXZhm0vRymKNY
         hXzA==
X-Forwarded-Encrypted: i=1; AL+hErGqbIyoXRdjwVaKiF8UV3zv3cugkMkWKYFKBZvw6Z1z+OggvmgCua9IzdgfYuGVqeqUUqLTs4z+0E8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8abi9HN0BLDS7BCg5RLU8AXP1AZTJemcQXlhwZqhxUCxnRI2Mt
	RL2W445BUwqU/eaWBOGFcve9mjB23ZRmkS/jU1AB1l67zXa1gL7N533ULmBbABzda0pCAVD3frY
	PZSTngeUHbWViKfdaDPZph0zABPwOfaTA+VDITEK+FHqy18DQWsaECkvlMtLHx0g=
X-Gm-Gg: AZFdTZdeJFgA9vKGH7MUy2rYsbRaEPDubwWaIxOP1ghbolmzDkMaCrs1f9rJrKk7DLy
	zJOyzbPAR5gElD6wl7fajGCbhtkB5ldgObyt5DMwcey07xOYRMTdweQ2/kXny7ueln9bY+DBQjW
	I1AtDoTqgBxe53RJ9ta2IE0oVEj4R6NxUedmoUqTkMDJuHAvBya+uhoGoDXVG/9MKKIjHjhYIdV
	iJ4iqeYJg8y97ZZw5H7CTil7Ka9omH3XGr5LG2BBo3aWKCH3KGaofrlXvdBHYYeyrnL+CYhJzuS
	IBV0ehRw8s+wdt28G0HLOhct3doBpZ2UyQO0yplbaFa7LjF5191YJUZaX3QBo94qVZOhllrna+3
	pzPzRUCBP59JlOo6HKp2B6fWBKzZFz0txrCAljr0PvVXoKzi8iyO1wbtgPlwWL+3HttwWb/5Vaq
	P4vLm6
X-Received: by 2002:a05:6102:4189:b0:7c3:ac79:9b09 with SMTP id ada2fe7eead31-7d7395b0aeamr24256680137.30.1796146560228;
        Tue, 01 Dec 2026 09:36:00 -0800 (PST)
X-Received: by 2002:a05:6102:4189:b0:7c3:ac79:9b09 with SMTP id ada2fe7eead31-7d7395b0aeamr24256640137.30.1796146559771;
        Tue, 01 Dec 2026 09:35:59 -0800 (PST)
Received: from QCOM-WFsSr66Fqw.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb39dd4e7sm339386455e9.0.2026.12.01.09.35.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:35:59 -0800 (PST)
From: Igor Skalkin <igor.skalkin@oss.qualcomm.com>
To: "Michael S . Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: virtualization@lists.linux.dev, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org, Eugenio Perez <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Vasilii Ianikeev <vasilii.ianikeev@oss.qualcomm.com>,
        Aiswarya Cyriac <aiswarya.cyriac@oss.qualcomm.com>,
        Anton Yakovlev <anton.yakovlev@oss.qualcomm.com>,
        Trilok Soni <trilok.soni@oss.qualcomm.com>,
        Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
        Igor Skalkin <igor.skalkin@oss.qualcomm.com>
Subject: [RFC PATCH v2 1/7] uapi: virtio_ids: reserve ID for virtio USB device
Date: Tue,  1 Dec 2026 18:35:30 +0100
Message-ID: <2f8bbf4790fbcbcafb646362290365c87f77b28e.1796144390.git.igor.skalkin@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796144390.git.igor.skalkin@oss.qualcomm.com>
References: <20260924160907.145405-1-igor.skalkin@oss.qualcomm.com> <cover.1796144390.git.igor.skalkin@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfX4Hm92xrNM82Z
 OdpfbHpn0oUvkTGxoK+kOx2Rgvsu9yWnFWy9sxgntPHYm6c4ppnwS15FI3kr5al1t38tfbKzKDG
 OcihzV9eCAh+AHeNzv4/RyH2GVHhyTxlm2sYNyS50lo5nLdMXFxAMQXmw1xnNYxSa2VwV7iYECy
 vI0c7yXIii0Bm7JoErNxki+R13xj2kmtPADvyHDPMgKxA4/GLVB4IJd1uBaFxBNuXzALj+3ch8e
 og7qN8W8iV1oODjlZn0XBYL9BLf309KVRi7gkKO2iWHaBNT/0+lx1KpOuhfdfVBZJ/W7rhtMx5g
 3ceIetruHrB3GvzJXKp7N2sBC+cK/cL3LtjLYF7u0b0rjlAwHh7n4j5J57nl9iX7GnLXq0mq5+2
 0LbtSGCdJ4EDN4HPv0lrl3FTfidbGvx04RA1t/Usr+ba9xd7JMriibsCq92CQUJX0s+cTcL2fl1
 2tlWMA+bl/UUatFUC5g==
X-Proofpoint-ORIG-GUID: YLYLkaUmg1HkFrlcBpUBF4Jft59eNrE1
X-Proofpoint-GUID: YLYLkaUmg1HkFrlcBpUBF4Jft59eNrE1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfXyOGnBxiRkyH1
 nCGHEX5IsMFMo6rn/pSQ/XHcy6iJ/buZlN/i8zssEhv9EWFlsKotusFXhQZT60SFmYaMKgKQ8Bs
 rWNc9QLn7HsqVw4cqqPisey1RfbyUyc=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0f0580 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=NEAV23lmAAAA:8
 a=VwQbUJbxAAAA:8 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=Pl0MSoM7mtt0T987DMgA:9
 a=TD8TdBvy0hsOASGTdmB-:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010070

Device ID 49 was reserved for the virtio USB controller device in
the virtio specification [1][2].

Sync this one addition into Linux, matching prior precedent
(commit d5a8680dfab0 ("uapi: virtio_ids: Sync ids with
specification")).

[1] https://github.com/oasis-tcs/virtio-spec/issues/211
[2] https://lore.kernel.org/r/20241129111325.952-1-quic_acyriac@quicinc.com

Signed-off-by: Igor Skalkin <igor.skalkin@oss.qualcomm.com>
---
 include/uapi/linux/virtio_ids.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/uapi/linux/virtio_ids.h b/include/uapi/linux/virtio_ids.h
index f9056af0c622..a3bc54602679 100644
--- a/include/uapi/linux/virtio_ids.h
+++ b/include/uapi/linux/virtio_ids.h
@@ -70,6 +70,7 @@
 #define VIRTIO_ID_GPIO			41 /* virtio gpio */
 #define VIRTIO_ID_SPI			45 /* virtio spi */
 #define VIRTIO_ID_MEDIA			48 /* virtio media */
+#define VIRTIO_ID_USB			49 /* virtio USB controller */
 
 /*
  * Virtio Transitional IDs
-- 
2.49.0

