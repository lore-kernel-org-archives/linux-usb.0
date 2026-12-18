Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582249;
	b=jUwLWA11sUO+ORThPS0wwFm1NgD+Xda/YLFx7kuJUHEs/CcRZU5VpO/xcrRXVobKNRcZ
	 gyGw6gCZFpTv7stuS3fWUer6gxzg4vzHnOFBY2cwyzUOx846G1ImYOCySOuCHQR7++iEW
	 Uy47b0Y86YYwpF4wsKrWJgJSryVUbaY5kYFMWfoxX9yDU/WDNkVSFK5p6rY4KaLRhnSy0
	 BkBCqixD9f24hSHAbZ/Y83hPCBYTriGyi811xn7nPMLUsd1CYApTeYMXPq1r3UMRY8kUK
	 04kzFOewZuE0NHvBC8YEoKoD7xT4KaxtxOzMCLzsXy+dS8a1+YbCF4rhoxtQK6qviXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582249;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Au2FUT/aq0R3hQoVx+GRzeTv2VnzG2GFc35biUnKnKs=;
	b=WC6NhBYpwohkc1yRwq/IpLTkdHkygVnEFWPgw0CCoRZelzTdiyKE/1OuqhrBMF4G+R+V
	 Wx2IoTvrRrYeVZq8kfuBWqIyJrt/C4yxmJzpOqwhYg7789BOmwTnY5C1OrBLl3SVJLaQ3
	 5YAE2GQ6ekbk8EjHW4TsYrj6SwgODd2S9jYolDDYQRLlDwKUOreSjQEV1rr7I7pBnIuls
	 f7mGgnfCchDHhb96WLiWkVZk1g281Wm01fs2F+3U77CtRzCG7CrpL8j5olrpzxKMDZIFr
	 sKgRAp455A6JzxB5KmKVCvOB81mdG8W+HlPBRtMdBrMHefsr8hFlg/KDB5H7WhQg4Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OrxsNa17;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73068606A32E;
	Fri, 18 Dec 2026 08:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73068606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OrxsNa17
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q9mZ2015425;
	Fri, 18 Dec 2026 08:23:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Au2FUT/aq0R
	3hQoVx+GRzeTv2VnzG2GFc35biUnKnKs=; b=OrxsNa17JccrVVR8on0y7uSnN/a
	O/88sAWar/LdcWBdlsxiiLnD8MgYCd02bs+IJtYiXCYChZ9cFUoHVeqIYeJw+a58
	iQKqSsGTtg1tPvUAUCR5NC7KHk3lKK18+0luh7f7HpSkldBJEC5y9NW1YYMqLLIO
	jXyz8midQcc4traDCMBfrL1HsNIjO/itpYMsbaQRoyrx5aSFWOyU0DEBsfAGHD+T
	3KyMuGUELpHXN/nvnIxVfoda4W6b52tLo4RcM4v54nWB0p+J6c8YZvPNWI03LTAr
	i1qccL889POeMTETMzcpQ8RuK8jVJq9HobL4Q4bsQ4hnv7eORyFZUoypy7g==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7aaq0p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 08:23:51 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI8Nm4P2026570;
	Fri, 18 Dec 2026 08:23:48 GMT
Received: from hu-devc-hyd-u24-a.qualcomm.com (hu-jthomasp-hyd.qualcomm.com [10.147.253.101])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6BI8Nlhl2026554
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 08:23:47 +0000 (GMT)
Received: by hu-devc-hyd-u24-a.qualcomm.com (Postfix, from userid 4845913)
	id A19B021CA7; Fri, 18 Dec 2026 13:53:47 +0530 (+0530)
From: Jeff Thomas Pampackal <jeff.pampackal@oss.qualcomm.com>
To: gregkh@linuxfoundation.org, david@kernel.org, nkapron@google.com
Cc: linux-usb@vger.kernel.org, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org, liam@infradead.org, vbabka@kernel.org,
        peterz@infradead.org, prostitisgabriel@gmail.com,
        Jeff Thomas Pampackal <jeff.pampackal@oss.qualcomm.com>
Subject: [PATCH v2 1/2] mm: make mmput_async() available without MMU
Date: Fri, 18 Dec 2026 13:53:39 +0530
Message-ID: <20261218082340.3402819-2-jeff.pampackal@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218082340.3402819-1-jeff.pampackal@oss.qualcomm.com>
References: <20261218082340.3402819-1-jeff.pampackal@oss.qualcomm.com>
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24ed97 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=mFpDiUaHuVjIO17bCSEA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX60zvi5S0yeLb
 +bu1nQSnE+PNZff1+FEP4U5MaCJ8ZSfeUkWkGwm82w3hBO80oDZTfmOboNxYUupPKMRMZQIgSYr
 Yoy8GgePL/CXCU3O1+GejBd/Sg2QGE0=
X-Proofpoint-GUID: 2cgRqbjQ7JTYxMEIl7dSc-9KLpmhg0vm
X-Proofpoint-ORIG-GUID: 2cgRqbjQ7JTYxMEIl7dSc-9KLpmhg0vm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfXxomaMLa2TKPa
 FAle4nFHR/3qlr9BBD+41ywAcUDbptyDC6aaE6mGjUOgFnWDcG+P/ArefFpKXm18I78ofSbkqcF
 ztuuSY58TxlQhkQmCb2yHuR5mnEzEJozUc+kE4rb8xZgRzEQh8w7YbhDThmHJgkXv5lULXexcih
 EhySey6rU3AZgiAAoRLytCm/VY+J1mOEvn8t/2KUt8Ry3b5EXN2N9daXRwMngEonk436a6O8DKO
 FpliE3ZaHNJoUft9FxFuIRbCiQpg3Oj2i0aBH6UQm/CPiCfodBd0dejNANnGnL6cNLrcyipEdxj
 Rb3G02UBJ8SGMwf1gdg5Pj73wPxSFWHfAHVgYpJo622EHFl32cMxRzTznhZ8uyj96OlkD4hxsl4
 kQxwQOjzMM4GXhYYNUXhNDzYr0yy5n/AAmmosd/iwXdVjOJAjgTFnoDUuzzlzr7GMN2Z4qmH9On
 UcU8EftE7AnpaFtwQdQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180033

mmput_async() is currently guarded by CONFIG_MMU or
CONFIG_FUTEX_PRIVATE_HASH. Since CONFIG_FUTEX_PRIVATE_HASH
depends on MMU, the function is unavailable on NOMMU
configurations.

The asynchronous mm teardown mechanism uses async_put_work
in struct mm_struct, which is available independently of
CONFIG_MMU.

FunctionFS can be enabled on NOMMU configurations and needs
mmput_async() to avoid synchronous memory teardown in its
AIO completion worker.

Remove the configuration guards around the declaration and
implementation so mmput_async() is available regardless of
MMU support.

Signed-off-by: Jeff Thomas Pampackal <jeff.pampackal@oss.qualcomm.com>
---
 include/linux/sched/mm.h | 2 --
 kernel/fork.c            | 2 --
 2 files changed, 4 deletions(-)

diff --git a/include/linux/sched/mm.h b/include/linux/sched/mm.h
index d7c6a942aa7e..52be9c9127dd 100644
--- a/include/linux/sched/mm.h
+++ b/include/linux/sched/mm.h
@@ -140,12 +140,10 @@ static inline bool mmget_not_zero(struct mm_struct *mm)
 
 /* mmput gets rid of the mappings and all user-space */
 extern void mmput(struct mm_struct *);
-#if defined(CONFIG_MMU) || defined(CONFIG_FUTEX_PRIVATE_HASH)
 /* same as above but performs the slow path from the async context. Can
  * be called from the atomic context as well
  */
 void mmput_async(struct mm_struct *);
-#endif
 
 /* Grab a reference to a task's mm, if it is not already going away */
 extern struct mm_struct *get_task_mm(struct task_struct *task);
diff --git a/kernel/fork.c b/kernel/fork.c
index 19c2cf8dd9ee..aa6a8115cd02 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -1200,7 +1200,6 @@ void mmput(struct mm_struct *mm)
 }
 EXPORT_SYMBOL_GPL(mmput);
 
-#if defined(CONFIG_MMU) || defined(CONFIG_FUTEX_PRIVATE_HASH)
 static void mmput_async_fn(struct work_struct *work)
 {
 	struct mm_struct *mm = container_of(work, struct mm_struct,
@@ -1217,7 +1216,6 @@ void mmput_async(struct mm_struct *mm)
 	}
 }
 EXPORT_SYMBOL_GPL(mmput_async);
-#endif
 
 /**
  * set_mm_exe_file - change a reference to the mm's executable file
-- 
2.43.0

