Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261122;
	b=JzRRpSfY9BC4yoWMaB2RAbpvjI6Bc8ZMRHAS+yG4fwAdMioX+0Y61C7Xrlq5holCzRJt
	 nfqimWPPJLBdmGxluyQNq6yTsvCWlzOXiar4fPc4vYq6FUxCWN4Id+xDJnojGj+EEjaX9
	 7m4NH23sYVR53qVr7+hv/waoC+R3iImxX3AmpyJr5WRnSPUbZzv43xAsF/WVpf+YXhJVp
	 BBxnPE0lQ3Qdg0fm+YDS5gw3lPKmofb3as4WV0TPYTkeQKXo1PPk2EfZ+iW6fJ5vV5Sw7
	 QznMLgUbzDIpBbODdrlPVJaxhlxtIUcmQBPNFQZMrKUuxcEUoEf2E737p/sejLGsjvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261122;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2wYVkuq/h9jR16IQW5gFygbiolSqvmHd5w2AKMW+vzk=;
	b=A4YEiNEETAdMHMFUPI3tnZwrYId9dNTV54UcKGlf0ePd1Wv2nVYxAlB3ma7xdkWlxp+S
	 J7YHOIchcVio7wmpDI/eu+r4JQsdN8i2ubPS8UG2evexOSVuhXFrJu/7uDh2rekUvAGCY
	 /SoaXLlY27xH4UWWsvS5aLx9eQDx8RZ7ImEHzkYgHXdNBi/uehVx+ChlO8kk4vRD5igjl
	 nmHrskE6NaJqEEIQK4QQA3qJoi1AoLE3XN2j6+CCJaoxYUGuDuzST90R8YBLJ6cq6fsSK
	 7+cou13uTVdi+4iOj0pN8KAWPM2SpNjaZBJ/LhEGbV0QLlc4xt91jqBv7i0Vc/Th9yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jfycPcZz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A3nxmkiL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59751606A32E
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 15:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59751606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jfycPcZz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A3nxmkiL
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk9nL3114182
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 15:12:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2wYVkuq/h9jR16IQW5gFygbiolSqvmHd5w2AKMW+vzk=; b=jfycPcZzma6PZvNL
	HYcnq1CVKbLEXYi5AcKlsavOh2apIuCqwqtFdTd/eByVnL/2wxfA6H1qaVy93Pyk
	3QreTHZd9Lm9XRPyTencpGSAboP/QM+fvce6KFfAWEPzjDmdOyfJ+s0UpKjzjfAQ
	0JIeKfnqQH06v2lB6nO1eD6JS6fCk0Kfi3tCPMp3Grs2lcur3NHCTSQcQPJdanYk
	ZdXust+vTA5pHr+D5J5UiVXy5h9OAJtfahyZdX5WMC/crJPNW2fAA1uEfYpua6Yq
	NRZc6ZEWC83eXcUWtd+eBNNSId+zJSkdwDGrTh12xGXCTYmlZ4GUibfyHn3EBsMt
	mlqRRQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfghfm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 15:12:00 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99f16253540so34417241.0
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 07:12:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261119; x=1797865919; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2wYVkuq/h9jR16IQW5gFygbiolSqvmHd5w2AKMW+vzk=;
        b=A3nxmkiL6afWdTM7qn4P1rTAXxPY3xLykpyxydVPJB1ofFLrwDGWHe5r6pKhUhDDBP
         bRAY9q3A/XFcmKtDXKZr3e/IZUkulIPDRNUkS5ALht/7OhmMsnFwIFuLshs9ArNVDclx
         7IJG0nTTmRlIFUcrEBg/cRJ2dNSklJ4LoGbSp1wbO1ngh1BqinxaflrB79iyPoQaa+dM
         DGAVHcV6ynkMj+0KKYq5I/4OVwkIDHkACXKrVKuje4kv0FTROwqJaiYLC04IgFCzhH3n
         d7WhCYb68Y7MbmGs2ZhDtwr9f0IyB+yUoRadUK0DFwl5t6qNVer+ZvhS67zUrg5Yugqq
         pZug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261119; x=1797865919;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2wYVkuq/h9jR16IQW5gFygbiolSqvmHd5w2AKMW+vzk=;
        b=KN4JV2WJxQH2mcVc/75k/xe4cB+5xE3PeQ4aaVqsmrnNxZyWTsnexhjP431K/+RcVV
         DwstTAl6hF9ZekN2amGSHPN6oeu9BqwnIodDwFbN71YdiwsI+w4CJi67wTZob7BeBsH/
         7zomS9vU/9ThhH34yeXg96E+3ILJlNVfdTDzY5m+nmX2Hew69K6K+trS15K0sUTATU5U
         59qs5uVKGVNxciygrhickWKljQxk2HqZD6mT2vOwGNRv5PniTU+cgZbKC2LREjnjHinf
         AhTTtaN1++2SYKs6oq8rPIFB+1s/5Wm5xu2aiSDsBMkLYhcgPI7Mnhv2Nw0fv37Pt0KE
         A0ZQ==
X-Forwarded-Encrypted: i=1; AL+hErF8aVkreH4ze0Xtjwe/DonwGvR8oagjchSd0+FavUTteU8kJNJBNSEXNTnG3lXyHthinxDN+gIaqGU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdIP86Jo4uZNs8lgiGOIV7W/qgjU/kj97eKVRiBWrC/Q8dKMuC
	hUYQvsHgMtNB+jz+LDednz2E3HQoc+YjiCkMyi7+OOAAnjKrQaOOzfY3CBUrqCM2/sJiyX3N6Dk
	74hdnyJY5CHrZ52iQVFsgqxoaamNiBBHasgMOBe2EGMqOnNwIsQT46gmNUG54rk4=
X-Gm-Gg: AZFdTZfk3APhyAZB8ZS9cYMOeqMTUJE+XwIbdwef375wdG3j9qh4QUq9JeJAW1CdfKY
	y4boNQgn8blugNpqrf9ljCL604Y0G2j5CvDqUldfOH7/nZpUV0oBS7aEsBFNd7af9u50WHmXieC
	Kloo/qQNC/shfjAAN+p8+vhZ27hchEE9fqx+GJPgtjUUTdFDJn59oFG7xPVhsXGFSSf7qURyR0o
	7GoCzinX+cmkwG07SxNWZwxhbELL4giuVp++Pf44Ga9IyD1ke4N+I+kZWWjspVFcnh15EdJ25cS
	g+V8Iu3j1j8WsrolMzkYlJDBJsMqsCYpO14ENxKP8Vp2FAsQuothVpWmQATOCRA37B8d/ThjT8G
	5Jlksu56IKKD9hmnPSajwW4gJk3kL3mUG/eNCOhx65fQ63arNZf6yd7aj
X-Received: by 2002:a05:6122:28:b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5f06bfb35bfmr5146667e0c.1.1797261119437;
        Mon, 14 Dec 2026 07:11:59 -0800 (PST)
X-Received: by 2002:a05:6122:28:b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5f06bfb35bfmr5146610e0c.1.1797261118851;
        Mon, 14 Dec 2026 07:11:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788eacsm191210466b.27.2026.12.14.07.11.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:11:58 -0800 (PST)
Message-ID: <45dc50c6-cde9-4b66-ac9d-a0c73100426a@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:11:54 +0100
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/7] usb: typec: ucsi: glink: Handle a restart of the
 remote before the work runs
To: Vladyslav Tymoshchuk <tvlad744@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Sebastian Reichel <sre@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Joonhoe Kim <26rote@gmail.com>, Zhendong Liu <yzddmr6@gmail.com>,
        Jameson Thies <jthies@google.com>,
        Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211161608.1773-1-tvlad744@gmail.com>
 <20261211161608.1773-4-tvlad744@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211161608.1773-4-tvlad744@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: gtPa6Y66S0JInKlpUpJvNxgshrf0YQRn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfXxuArNJYgzxA2
 KVINQHAX5Y+32878UGKqwBUnVebr7CfDYDay0Qr7iXWndamIf+wRBHcqCeydur2a6b8eZ5W0jj1
 28uTf2dcfT5/ra4KTC/Ie/jVQjnuS/f7FActD986uHUCKG6l5u5bNHnIoSobIDfRGVR8YK6AseT
 SEipabRsdp9dNJznKpDVkv63hovb/ZhW0mrHjlaEBZQ0k2UhKE70RuMG0B+VawAPJ/cZRvD0/Zl
 xqalpRFpqKctADlNYPSKcgugsbwg2duAkaDUu3O5mrWmKFEnU3g4huua7ZleIRCaVZSLwoaJE9f
 MNVSu53SEx3LTiqEiEVkQrtIJJF5ixZjbZWxd+IfWg/t2P9UxhNrWvcz8GlKIZlcE7XO3PYNgOH
 Cq22gijJBBk7BvIa49eaofi95JX8Niju4mBmS9I9YMzXufhrmit+dsc1SPukJq5L2Kh3ydA/xGO
 S3M9AmTvquYe0z3XUjg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX3UYpmR49NPB2
 /7klqPbcrHHbawlZKajB+zgjrBLppW1Zc2SC9i1tGyfPExch3XInfqD3PYmawTt6QiL6sVhnYQv
 /zsl/At5O+yE26cXwRHK8J3T5X05oNQ=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b200740 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=8g8cvIIJr64e1QiM:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=_PGWNOzAHssHZ3qkpO4A:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-ORIG-GUID: gtPa6Y66S0JInKlpUpJvNxgshrf0YQRn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140060

On 12/11/26 5:16 PM, Vladyslav Tymoshchuk wrote:
> When the remote service goes down and comes back up before
> register_work runs, the work sees the service running and UCSI already
> registered, and does nothing, leaving the restarted firmware
> uninitialized.
> 
> Record that the service went down so register_work unregisters and
> registers UCSI anew. Re-read the service state and clear pd_restarted
> after ucsi_unregister(), and only mark UCSI registered if
> ucsi_register() succeeds.
> 
> Fixes: 11bb2ffb6793 ("usb: typec: ucsi: Move unregister out of atomic section")
> Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
