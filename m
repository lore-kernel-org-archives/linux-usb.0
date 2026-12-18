Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582249;
	b=2cbdPJVbagWlqfE4poL3Rt/yus3/GC9MonsDhl0MqD21vmCEfDpNfBVnUvOOFlIrS4p9
	 UfvjvbkJ2DiK6q127s7uFIhfjarahT12Ag/LYWsr6eOn1O1WZNVhnAhxIfMKC7Pwiion7
	 MF1oQ5XyZAQ/9aWpyzq16iEINW+/ZmgXU46eka+gajeYaRHam6UAiUclTJBuUvY44s59X
	 SIu0G6PlgJrtodFwI1h9uQzEvx7HZ/6XeKY7WhNyeARmOb2QHx084jP8Ky/B7vAIbeTdM
	 UQ4EJlNL/vpxAqvrEIAX/dkgqPBN/19gdm+tUjbTdsjpq4wsTA/vZDQ7YhJZdzzNUnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582249;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:X-QCInternal:
	 X-QCInternal:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X9Pm4oDRre47NXpeQNAMVDBqUa/doerBhEs3uI08hVk=;
	b=SMyGS40ARyEIk+x+XjdXK2Uun8ceBKeLKqI+1KBN3YgWuuUjMXfUOeEcn9z/anap4g9m
	 kUsW0wIvZmwt6wWtOAHtalBlCtmrXaXR8lI4XSMrZcmAOiuVAsNNGbBwcGRHO3HC8T2NS
	 dl5c0uLBxjbh7TEp5+tkXSxMgQ4GySnVt7a6NWNZ+0JiUwfA9eg1VIPILr3Hy4ZOUExax
	 j3QLvBEuRSgVFPxJQfSeCPtEAW+zXvcBQDFPHgYxWuCUMa8rnHzOkJiktd5CKDBDtid6y
	 Svn/8RDWRSHr2UvLKvcs9qvcYwbCJB2TA2aJMJQYeM/BIs4I4uASqFLoBjpndSDrRnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="nanPW/pv";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72FB1606A32D;
	Fri, 18 Dec 2026 08:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72FB1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nanPW/pv
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q8nA2015403;
	Fri, 18 Dec 2026 08:23:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=X9Pm4oDRre47NXpeQNAMVDBqUa/doerBhEs
	3uI08hVk=; b=nanPW/pvv1E5X4rxanZlGnEe1mkpGI4mhmRnS1WQ5ww9E8p7sjb
	Cqx6fbOfe82k+4F396ySRShvDSbP04h3b5GOOaESXLTj/xh6SZZYYd+la1Wik0iY
	MnOhIyrm/goWA72EGgIZiUO0JxRF3PS6g0nIB4gfZQQfvjfiy3GnF7pe0iMBRfzF
	8nd15IhTjvkTBDdPuW24Tv1WfuzR15S+F/yfgqvysFT5oZRNaS7vEXjb2eiIozCC
	gLd2XX96dN99BgzJUEEsW6MZwMepvBin14yKuGiF/5qREg2+Se/014oOejQsvW4n
	dtERyLWOkVfLMy9por0LOsD5zuhvxX755Wg==
Received: from apblrppmta02.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7aaq0m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 08:23:50 +0000 (GMT)
Received: from pps.filterd (apblrppmta02.qualcomm.com [127.0.0.1])
	by APBLRPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI8NlWT4020366;
	Fri, 18 Dec 2026 08:23:47 GMT
Received: from hu-devc-hyd-u24-a.qualcomm.com (hu-jthomasp-hyd.qualcomm.com [10.147.253.101])
	by APBLRPPMTA02.qualcomm.com (PPS) with ESMTPS id 6BI8NlBG4020354
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 08:23:47 +0000 (GMT)
Received: by hu-devc-hyd-u24-a.qualcomm.com (Postfix, from userid 4845913)
	id 9FBC82254C; Fri, 18 Dec 2026 13:53:47 +0530 (+0530)
From: Jeff Thomas Pampackal <jeff.pampackal@oss.qualcomm.com>
To: gregkh@linuxfoundation.org, david@kernel.org, nkapron@google.com
Cc: linux-usb@vger.kernel.org, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org, liam@infradead.org, vbabka@kernel.org,
        peterz@infradead.org, prostitisgabriel@gmail.com,
        Jeff Thomas Pampackal <jeff.pampackal@oss.qualcomm.com>
Subject: [PATCH v2 0/2] USB FunctionFS: defer mm teardown during AIO completion
Date: Fri, 18 Dec 2026 13:53:38 +0530
Message-ID: <20261218082340.3402819-1-jeff.pampackal@oss.qualcomm.com>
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24ed96 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=BMSjmXE9UNvTtHjolUUA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX0Q/EDEFEMjum
 HnW4AgzxMXSvbVfg5ItZJtSnOJVUGBy50SXpK4E5kPYRBLQNNVpwc9f7EO2TYaD/jtLXsBGUGvV
 OJe0CV27yTkpy/9g1/2pIFRk8YkaELA=
X-Proofpoint-GUID: WGIaX6-L7b5UzqjM-ua7YR8j_Lrp8-qV
X-Proofpoint-ORIG-GUID: WGIaX6-L7b5UzqjM-ua7YR8j_Lrp8-qV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX9uaMp5+Cd2M8
 UWSlvfZJdEwHVpFDhGWEnPc5/ydwuslcSP1XH2BccceMP0V/pufaAqMH+hhNjgBv1sHmINnHIgs
 cHaOXPKURD81bXxk61uSxZvi7Ne7dEf1sxTtxE850YE5IxCDvkTGZtTh4UjgIZQ0nIw9E8X3Rsk
 zP/M4bi5LKzffV7hoJgasuJ9+tucbxegJl3qwJpvxBGPvCRqycdMvSPTjvKBDzZ7R8wXjg8cqcm
 PIVo6xp2AErRVFe/2SlhF1EaaqhKRPgW6VLzKrbEIzJiCpes0df7jOKSt6pjhTJoarIsoGEKygL
 ddwx9VgkFvURP4AwkcVVHH51nPDf2N6Uljv/Xj7PYW93CjCD2by+aHH2g2VWxEPfB/dHd/NVHAU
 DpF8fVs67G7Whi4jG+rd8WcwRMB+WjeaOfgqYaKOYxGeTifk2H8Z8R0A8a/TcNSe+dAMk7eNSZc
 ZUVqLvMC6xRqk6o99Bg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180033

FunctionFS handles asynchronous USB I/O completions through
ffs_user_copy_worker(). During gadget teardown, the worker may
release the final active mm reference using mmput(), which can
synchronously enter exit_aio() and wait for outstanding AIO
completion work.

If those completions depend on the same ordered FunctionFS
workqueue, the worker may become blocked, preventing
ffs_func_unbind() from draining the workqueue and completing
gadget teardown.

This series addresses the potential deadlock by deferring final
memory teardown through mmput_async().

The first patch makes mmput_async() available on NOMMU
configurations, since FunctionFS does not depend on CONFIG_MMU.
The second patch replaces mmput() with mmput_async() in the
FunctionFS completion worker.

Changes since v1:
- Make mmput_async() available on NOMMU configurations.
- Add the missing Fixes trailer.
- Split the changes into separate MM and FunctionFS patches.
- Validate ARM NOMMU compilation with CONFIG_MMU=n and
  CONFIG_USB_FUNCTIONFS=y.

Validation:
- kernel/fork.o: compiled successfully on ARM NOMMU.
- drivers/usb/gadget/function/f_fs.o: compiled successfully
  with the updated FunctionFS code on ARM NOMMU.
- checkpatch.pl --strict: 0 errors, 0 warnings.
- Runtime reboot stress validation remains pending.

Link to v1:
https://lore.kernel.org/linux-usb/20261217084715.2146163-1-jeff.pampackal@oss.qualcomm.com/T/#u


Jeff Thomas Pampackal (2):
  mm: make mmput_async() available without MMU
  usb: gadget: f_fs: defer mm teardown during AIO completion

 drivers/usb/gadget/function/f_fs.c | 2 +-
 include/linux/sched/mm.h           | 2 --
 kernel/fork.c                      | 2 --
 3 files changed, 1 insertion(+), 5 deletions(-)

-- 
2.43.0

