Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822839;
	b=GfxszaEQAZecMVd/txB7T2c+k5yyfnwb9VlsYRPVkdmwECa0CIpI/0RcPKt2XaxeWuqQ
	 HtQcl4w0LGTMzM5Q2GeTAbjB85CW/2ilp97ux0EB6HQo7TzT+wHCTBNxugHvn4g4glTk9
	 mg8OxwrKr/xm6uU/39aF+Q80ljnD9+ZQrRwdrfxX4A4512n3qeXlRYq+xQfjizqYCBHyM
	 +r/nJvXEO7B/dvZa9EtayY8lDy+7wfVj+r71j6ZhJQYsBeIAXpIhHC0ehKjkJaxCyp283
	 JSBAhTyFRFFcnIbFxVRQDnDRWMnwvwfloY2Zxn4ZSjZBIROR0T9ALOr8tzCo5Gcol1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822839;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3ax9mn/ofTf58q39y3RkDNLG6KLQ7HcJYu0WopzqAB0=;
	b=4GWfJ7wFSnMfMP19KNA5P8gmYSWYtxsPYq6LSaFukjSgHsj5GRbG8KUy6qeIxG8D/U0n
	 Jon8tB7XecBKinHeliMNjmU8+tvQ/Obm9yPYDVRS0JBILAXbIQYdkfBspYtHgNMKHKg94
	 edYsF5AUK7xM0lanNs/jHas24oQ0tTyXXVMko7aWHV23BHxqic386VoKgLU4uUB1C7adh
	 DGktVIWiC+6PHK/BV5CnV2C+jwOy08m0saqPp3Y6vYEq+FUxh7MDRkO4wRFQ3XwcEX+24
	 W16DVzKQVc97U3pd6iBLY5JQlvDZqKkfLQQLjOkvRybcya+u96c8Qxis75pZr4xiDRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mcsIl4MO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B7gNobUl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBACF606A32D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 13:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBACF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mcsIl4MO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B7gNobUl
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASWWl3721494
	for <linux-usb@vger.kernel.org>; Wed, 9 Dec 2026 13:27:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=3ax9mn/ofTf58q39y3RkDNLG
	6KLQ7HcJYu0WopzqAB0=; b=mcsIl4MOM9h0kKWbXDCsyo640+9WnYSDq37zITJd
	lj5ScIB1SGAu9m6hmck3LMH7DzxdGdgPQHaPqFYR5JlbF03L02ruz0XKDPIH7rRk
	Z/8D/IkNJznkHgpxGGpft/+x9w0G0vEG3qNP0BXYa912UN1TGdorwgfoH1X0w5lQ
	+q/913lbVSJQB88y3UtggpHH9/ZgUOrsOO1WjsjRqeaDBOq9ArYKikAl2oOMlTzR
	JDzbdSLfLQnOzBYturgUuy3HW/iKDolMKaLNXfrG11Cb2Jiy3YUJ7vfmiamBka38
	z3hZvqcpE32MrQVn6whKWSHhDG6L0fUCq8PUhK9o0iMAgA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf23hy0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 13:27:18 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b587df8d13so368195c88.1
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 05:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796822837; x=1797427637; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3ax9mn/ofTf58q39y3RkDNLG6KLQ7HcJYu0WopzqAB0=;
        b=B7gNobUlWuol+n5d69t1knDjq+SBo/TxCdJEa6dqtG5rLOh3Rykw5J4C+lelNdx/aB
         bZj1oYVP9Ui4Y6fenUR2tYWQsOWz4j3Q4oM1JG7cMNYasdmiTCQlvOCsRVvoSP4THJoj
         WKUimivGMCEAZABE8vXCSRRnT5eqtXziMUoF0XwGi5NtJPQbZD78nrogm6u5jJmHy79X
         JgFjVjM7SfB14h2mWMO3koBDwuY5LXryZu9BVeyjvfKQg/+HOIqynpXvlRTeajN+cve6
         b0jnB9HEc7rjGffGsAcDbRBDFq8SswNpPv6eK4bF7B1Y7lgoP0p6pU/1K64mSMeJs95S
         6XBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822837; x=1797427637;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ax9mn/ofTf58q39y3RkDNLG6KLQ7HcJYu0WopzqAB0=;
        b=F0Od8z5xfQniLGf8YtYCRg/7/Swqc19yWModzBD2QD0heiuU8a1u4AOSkBH8r1bs+N
         ME+Uy0OzNr2wC+JVZN+K4v44zpbQp4V6XycPi+07Waq29lpXs0V8fx3ksnmtKpGvuydr
         CaahZ0zYjqWpbWeYcOFNYI20G347EQFd35CwBsCD9GA7eA6PGhJsFZtvYx7AL1sUhey9
         TJAiq9OCBBUsOmQDpciBmRr+ZPGtMUXxcGaWs5GzY0fiGfQpw+PRJ7pwOf78lkshGoJB
         3useMXX774Jbokn0HnS23CEJJdsb6pN7+RQdvsHdBGiRh50sDV9LEuCDCKK9Vz0tFoC8
         PoPA==
X-Forwarded-Encrypted: i=1; AL+hErFVJbaBezeQlJn8+g/sjG7iOGNo4Eqt3WQWLPS5xfJBYwVLdBOaCR7QEcd4Mvx5/51WcdzecHiStaU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+IlC6CTxILUB0uOjLQKV9mssVvSH9ko1+JR6Pu6iiXpneyQhHm
	nBylJ/naK/Pjp7bPrEqZVnlAfy+JUxIenwrmbZBba81ylJocwd3R4Sr0dXDCsdR5bKgLlS2zWpn
	HspKUZhx5bz2L5d3kcgE25LnFI8sSTrIgCafSXEUCkLGzk8W1l8GH64D96gttFBk=
X-Gm-Gg: AZFdTZemvbmHcDKjv2qy733xGkcy0WevPtBmMbsrF/lxJshMOdpyWE6Q7h8ooHy7254
	NQjAzW7idMQnDLl9r7BdJw4I/NvXlD/7RuuCWuhk5ywRLqS0vOA515wn4OpPBSb1Pq/plIVFgR8
	jlwN4Pqyx46GEqe/CGL8P55sTaMMZ72PYmmP6k+FgM1XXXDK85DcOY393xDb55HC2vrj3+0QSDD
	faHREUS+bYsnruBCT5ScGyrFQ14thY31lpat/hfdjEz/UZm6l7dlNx2RPaA0QRTInHbaY9eF2MQ
	G4q8CkdfcdElWz6jNoqP2rjny2vwRsIAfRtOTwBkLveYgRUPbTZ7dy8eMl3GgA7c062/QR3FcQp
	J/LDJkvli3oR/mHeR/tdrooAy+ltHsNTx1q6lBv3KYUOTc0a//DgZYtv0ghw1zciTzbWsIp6BZQ
	YrJBFhRpDet/ajlQ==
X-Received: by 2002:a05:701b:450c:20b0:1b3:be0d:696c with SMTP id a92af1059eb24-1b5fe712c12mr1947469c88.1.1796822837405;
        Wed, 09 Dec 2026 05:27:17 -0800 (PST)
X-Received: by 2002:a05:701b:450c:20b0:1b3:be0d:696c with SMTP id a92af1059eb24-1b5fe712c12mr1947424c88.1.1796822836914;
        Wed, 09 Dec 2026 05:27:16 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe65774csm9627645c88.3.2026.12.09.05.27.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:27:16 -0800 (PST)
Date: Wed, 9 Dec 2026 21:27:04 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Andrzej Hajda <andrzej.hajda@intel.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jonas Karlman <jonas@kwiboo.se>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Jani Nikula <jani.nikula@linux.intel.com>,
        Rodrigo Vivi <rodrigo.vivi@intel.com>,
        Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
        Tvrtko Ursulin <tursulin@ursulin.net>,
        Francesco Dolcini <francesco@dolcini.it>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Pengyu Luo <mitltlatltl@gmail.com>,
        Chaoyi Chen <chaoyi.chen@rock-chips.com>,
        dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        linux-usb@vger.kernel.org, intel-gfx@lists.freedesktop.org,
        intel-xe@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        freedreno@lists.freedesktop.org
Subject: Re: [PATCH v8 6/9] drm/msm/dp: don't take extra references on
 multiple plug events
Message-ID: <axlXKDfj34f_SNVp@QCOM-aGQu4IUr3Y>
References: <20261024-hpd-irq-events-v8-0-6ee949e7a384@oss.qualcomm.com>
 <20261024-hpd-irq-events-v8-6-6ee949e7a384@oss.qualcomm.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261024-hpd-irq-events-v8-6-6ee949e7a384@oss.qualcomm.com>
X-Proofpoint-GUID: jp0vWnFXAbp7RKZhG3RNhdgdTJ2Kqnaf
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b195736 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=JkxURQyaf2HWDfi6YhsA:9 a=CjuIK1q_8ugA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-ORIG-GUID: jp0vWnFXAbp7RKZhG3RNhdgdTJ2Kqnaf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX/OdExgxTbl6p
 TGn7yroUBNIKE4qQzFv3LkpEZyz0Kx0fyQkk5l9X1tlUBtYuvVipU40XWLLVJG9g4pQH+Fintfk
 weqaJHRzC5eiGEa4uaXHWwO9TDRQZD0vn04Ou/rEiPe+jIF9ANhQhnviMhWJzt/imoEqqml6z+7
 Ay9hmcC4K71PaSGNPurA0zjV1yffg+/fu5U+xfPogMl4FbyqH+SP8u4sqF0ld1hTsGxfTGrPeTF
 6BbVcmo0tktuY+oWzB1Dl5pvH3d8DQ7BFAnZrUevItavN0iIwHDwcWMX25HWu5tvFVwwxKMgQ3S
 dloI3Cgt7muyiLtuflbaF1YHJ9FcQeluHYXvjRc9ApZ38yflcxBOglkn69aN4Xpn1jl4Vif7bMt
 G0pmrJW2WcKnHVrbzPibKLgRyLBDGgnzlzzZ0pzkrzthy1gkP6BKMZaosONwlwNrRj646uNUYLu
 Cfbw3TZaitXCAp+xQ4w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX8bo4RRvwfKK/
 B8kfTMkG2Lj9KeGDSU+AY9p6NQYXmA3QsOSbil9ZgSl8INOK1xc44ccNI1RhmdSok8o/iJZvQTb
 dzJUX+YlM1VrJ5RZJS74qAN5Swl27pg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090050

On Sat, Oct 24, 2026 at 03:35:22AM +0300, Dmitry Baryshkov wrote:
> The upper layers might signal multiple sequential HPD plug events. Don't
> take extra references and skip all further HPD plug events until we
> receive the unplug event.
> 
> Fixes: 3ea2d1c3d154 ("drm/msm/dp: turn link_ready into plugged")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

This change landed on linux-next as c354a5ff0cef, and is causing a DP
regression on Nord Ride/RRD.

  [    9.540062] msm_dpu ae01000.display-controller: bound af54000.displayport-controller (ops msm_dp_display_comp_ops [msm])
  [    9.541255] msm_dpu ae01000.display-controller: bound af5c000.displayport-controller (ops msm_dp_display_comp_ops [msm])
  [    9.541290] msm_dpu ae01000.display-controller: [drm] Using Transparent Hugepage
  [    9.541751] [drm:dpu_kms_hw_init:1193] dpu hardware revision:0xc0010001
  [    9.718545] [drm] Initialized msm-kms 1.13.0 for ae01000.display-controller on minor 0
  [    9.720976] msm_dpu ae01000.display-controller: no GPU device was found
  [    9.774131] [drm:msm_dp_bridge_get_modes [msm]] *ERROR* failed to get DP sink modes, rc=0
  [    9.827722] msm_dpu ae01000.display-controller: [drm] Cannot find any crtc or sizes
  [    9.829897] [drm:msm_dp_bridge_get_modes [msm]] *ERROR* failed to get DP sink modes, rc=0
  [    9.879727] msm_dpu ae01000.display-controller: [drm] Cannot find any crtc or sizes

I just sent a fix [1] for that.

Shawn

[1] https://lore.kernel.org/all/20261209131935.604069-1-shengchao.guo@oss.qualcomm.com/
