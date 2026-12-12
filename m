Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112717;
	b=A7m1kkkRbDbDQTpwi2C7/reLL12nstGSkSHpQIzg3Gox9HLJdN4wNvXTY/YmOrwM+h/O
	 6FbyTquy25BYO/RaLa/tQnUZcruyh6WPVzeFD/y+dxzBrTA4SS1yf1MAkpgGAgwi4FMb4
	 me1rJvPYlmCNNSFZhSov+XZkYJchCPXdZ8gfpGDpnZqgmHjYe7XSm1yH5U1mKlmYw1oqG
	 CbGbzjUcbBHyqRi1xakPNzEEder296zwiCAQ1HUAWm83xCKyES0MPE4A947J+ql8maJrG
	 hXOMNGW8SzFhR19kGSbPSF2Lj4HxyP6YefCGt3fCYWIA3VR/wqhTplOXPL+zBk+XFBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112717;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/vkqK/Tz6AcOXojfyXQKnKzLac14AX4obzRuqKdZf+Q=;
	b=wheiQCLtdfrPdbsuIuMh1ptHgtNzF1reYXdc6J5Y213yGfYO4s55PQGL2r6yj5wWbYrO
	 v7k9y+75IBT+QENlEV2bxQ8EIP4ug1BTLjK8s4hl3JN3ErZ/YgoNgZoRAAEpAzt/50vHN
	 +g5yZXNp3y+FWnaSQuhV4VYDOT+b6M1DPaDdCZQw0IoxO835kvq5NPsaw3NvHd0ltqOy2
	 q7MbIynGnC7i6GsUV42ogF5FMl0+s/ozreNq6dNfOwoCL7icYB0CYl58HfCxMoNfLc/8I
	 8ItROLgxR5utjEE4HI4QKc10GkmM7/1/t2lNq7x/3YMxPZIXmdd9PmgS29SHyHnGCUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LVYpS+jq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SJ21bH5j;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12FE3606A325
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 21:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12FE3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LVYpS+jq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SJ21bH5j
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbV8P3105844
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 21:58:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/vkqK/Tz6AcOXojfyXQKnKzLac14AX4obzRuqKdZf+Q=; b=LVYpS+jqvttT+EZR
	VjqmvRCLIsX8dwSGVZkWrMJVW0idHuPZ5fhJ//om+0+8OYJizjlR0xSI2h5QCnGH
	yuYrB3l2febzD+iYBwhne9vLJAtvMdzJ37M18fZvxcdeLd87mWWWRhdpcyPl1bsN
	50zHp58origVQFnBV+JG4JhGpcTLr9uiLa90Dy120uYAqxN+fEcd8Iq3Btt/1ZoP
	0XDRmYU6cJU4Cq5g6X237SsywYAxY58H5r9FKHMaPaIwriLBVmvDzbY46CvfrTSB
	x2GuY4sALrqi0dJxYX8XIXBJiLaXwKXMOTg9U5Ftwu2CpnzMfkvZGM3orTgqjeFP
	ONI7zQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjnshp3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 21:58:35 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-537548d4bc0so57811071cf.2
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 13:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797112714; x=1797717514; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/vkqK/Tz6AcOXojfyXQKnKzLac14AX4obzRuqKdZf+Q=;
        b=SJ21bH5jpGDZn8kBkJcpdFPtLebgHSQM4DgLPTtKyBIBH/Up+s0id8QcJmNypT7Ec0
         JpdaWCmtwXv7QAfTnxbGfY5Sp6lbxHnbblC/cXL9svBbOHF4m9iDfBzGAioWpJE4IhIn
         T6idKICW2/w9tfR8NJm7kYhemncQjFvN2VaAuGRH1nm+K8vLq/+rSVVCopfaO4w9XQFB
         and5s/WU3ueuLnn/A2BlxhGIKX00H4CWlC+Z2AqXuyUaToy8JAwdYe3oDA1TiE9k8+Qs
         dzYGvhric+9HKehuEpRy8+LC/DieC21YIRuz/ahAdrkBsi3Qt2Gt95Grst1Lqnymcne6
         rBUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112714; x=1797717514;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/vkqK/Tz6AcOXojfyXQKnKzLac14AX4obzRuqKdZf+Q=;
        b=HpdDfqNEbG/MD0MP+O9SkrnjfKX1W9dLb0wqutdqzISp5Eg47iK4brvNPlgLPSwVe/
         X8Vex/g471eeq8PVq2d8vXIwpiMjdHXJoeetCvd5j9U/khhokEujMlBt+7nFjFHydYWT
         i0BlERYODnXtx50UWcYVjF28+dW3JH0/cswvPPUD7U1HhbIH9foIwLsA+cWeTA0QXv5g
         M6lLnaXRirXbFIXpo2vv0srEDWuNeVgNKQ0QQcYNntaZ6FfzeOpY8Du67fEjVx94ICZZ
         XtYYzXbbb8qnEd3seJfRYyvqCLHYR9hz6jt0hva7HB4Wr0ZzweNui5Mj7jHBJOwRGqDE
         V6Ng==
X-Forwarded-Encrypted: i=1; AL+hErEVoPFbCkbhbEAmJUlJeuhhZaQN4wx+jEkc1MfsScKrLSxB7FxKDh6S4qGQ4tX9TdbSF6RcB5tWJxU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Nl/zcFhnNdWm8Ri/+mz3MNQq6T5IJr8TSh7JLuDR1p5AnahWs
	ZlIsBAXgg9xALjqVK5S19zOteS3q/QTHVNfpkOO58pOGsRgjX+MUSb9llSPrMiOejhyqz5a/w3Y
	Bc3NcsLk1mKKzJVRGmt/xgZMn11UcyKbkItNm4uoWpE+zpz5Kto2Pgp0mW/c/G7PBWLbijDU=
X-Gm-Gg: AZFdTZc7FA9W24XJO51NXV/8vD5IYHJNILa8WjoSvKc563EFZQRW2v7yAIVFLbztAWb
	8yKCBiRjbSid7r1tI6NQdHYAstzvUnJDnBWMC4+A3LDWHyF+NKUlOCl8iKly3f66QDWnQZntLdU
	F9CYXlGynor+N3AtQ2UI1VIM3DCVFom/38NRN1Z4/1neT647+Lk649YVp3l+mM1ZYHqNA7ERIAb
	LkTCBlOgl8ZA1tTha2+nML0EsMHZeRQgtxWTf+14wNO17LB2gRSk5cxAure1fGCUt6nvtfEbVDg
	apTjnw5vbvJhMHSrj8ThIPO2OvtGOelp4mk5B56jL4aV5JWwiQymPTwkH1uK9T4MVpXpzl2j41+
	3Qx4xIIJK9BQlmJuFKmWeKqHKswA10zND8G82m757YSBdtn9w0bNbgp+yBmqGWM1BMru+hUwoQg
	4MzHVP4HY5BTOjLofXcKeapigUeJm8BHbEEex7/vhRwBE+ghXzdXbXF2q5BzIMjw==
X-Received: by 2002:ac8:5fc3:0:b0:536:8d0d:2d96 with SMTP id d75a77b69052e-55eab5822bemr36127001cf.13.1797112714161;
        Sat, 12 Dec 2026 13:58:34 -0800 (PST)
X-Received: by 2002:ac8:5fc3:0:b0:536:8d0d:2d96 with SMTP id d75a77b69052e-55eab5822bemr36126751cf.13.1797112713650;
        Sat, 12 Dec 2026 13:58:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaa8d3sm335757e87.40.2026.12.12.13.58.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 13:58:32 -0800 (PST)
Date: Sat, 12 Dec 2026 23:58:29 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: =?utf-8?B?UmFtw7NuIEplc8O6cw==?= Miranda <ramonjesusmiranda@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
        linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] usb: typec: mux: ps883x: Clear the connection status
 after power-up
Message-ID: <apgwxjb3l3wx6uxuk5srr3bvhtw4or5x6jjdxqz4neelf5yv27@p2gpmlbvat3q>
References: <20261212091405.4182165-1-ramonjesusmiranda@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261212091405.4182165-1-ramonjesusmiranda@gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA4NyBTYWx0ZWRfX5ShQxl4YXfls
 twvePtT+0sxpPn554xLEvrBQ7glOX+7X2olNJ8gluEeOCX1MnsifsYHrzqUGEfCf4gmoZlZv+mm
 p4bUH1RkSsdL5zMHuKtuUcN4VcJuyYFPTJy6R2xjM5Jjw97m6c87Y1cDuvxLHFKXqoGsODZEmnH
 8crP6AIn5886K1cJGuSe0ngqC6hRRzAhfMdNoxng2w1Xlwcxw/X10OYijAJVqQlWjzZd+VaW59O
 hGA7AMFpga0aNTTwCFEP+MvMObtIl1rUVkFuzeUGU9rRntk7gSC0BoAhz4HTmm6MLIXoOKr4Ebm
 d8ffDQJ0izg1/Qd2EafA33PRvc2cwXnWRUCzv4nUjVyu+xxyafv1AT5bVVMgBMKPmy40TvPr7Kk
 2WvenEobCdJVBT5yTSoGXGVZVv/lwqoCOo61Ou7/G4Lh7H3pGYMlY4cA9NssTqeGNDDm58QoTVv
 0YusTm7jte6NVybWfZg==
X-Proofpoint-GUID: Wf-kqbwUTZ7CeyDMq7zW72SXw3syvdPo
X-Proofpoint-ORIG-GUID: Wf-kqbwUTZ7CeyDMq7zW72SXw3syvdPo
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1dc38b cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=NEAV23lmAAAA:8
 a=pGLkceISAAAA:8 a=DbrfgMBqibiiUJuDqIoA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA4NyBTYWx0ZWRfXxEEkBwlmrmzT
 FH2kXAvQiPUArLcFU1XvLuMSJEGpE6sRPSqIPDWbfr3PQXrSHaoJ+9sviv4mtHwy8XpPDyPTAg0
 0brO8xnn1MU04bUiRVFYLoXBRX2LQJY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120087

On Sat, Dec 12, 2026 at 09:14:05AM +0000, Ramón Jesús Miranda wrote:
> From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
> 
> Since the retimer is powered off while nothing is connected, it gets its
> final configuration right after power-up. On a Surface Pro 11, a USB 3
> device plugged in with the reversed orientation is then not detected at
> all. The normal orientation works.
> 
> Write a disconnected state and wait 10 ms before the real configuration.

PLease check that it doesn't break possible cases when the USB
thumbdrive is plugged in (and used for booting) with the USB-C being
loaded as a module.

> 
> sweatshopking reported the problem on the same machine and proposed a
> similar fix.
> 
> Written with the help of an AI coding assistant (Claude).
> 
> Link: https://github.com/dwhinham/archiso-aarch64-sp11/issues/42
> Fixes: b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off when not in use")
> Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
> ---
> 

-- 
With best wishes
Dmitry
