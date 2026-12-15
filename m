Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342496;
	b=tYpnpQg0/tIiAjx1CFquMxn3E00eJFAxcEmb7gGlVdBvXY5dzaQ7MYwVHupqCn3BiCHV
	 FksUSpc/PFJnsexr3hrItEUcINLje2XJlAy7QuGlMEdo+7E9eBnfJ8Nnq6zE9/KQhL/bK
	 ZvAOfN2SJNvLF9m3ho+Z/aEWVQqq1IvQnh4kRa0HnL7kRm0U7k8Zi+Llkx2Po2xkkHmUo
	 i7+veUEVSs0FhkRoIEkYkrhRgcgUu02jStBEreCZf8CbCSi6IwY5lN9rApkQtD0UPPEOq
	 4rpsW2n+bXx/ZpOOZX05qMZSKBjGlq8jrq9K5G2uoCRdAsMIQmKLvAMmLYh/8dOhuKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342496;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2OBEZkPuNM64UOSvSYxoKix/v5QWVoGuFG4qFIUNBAg=;
	b=h+wcIQMFWY/fbS31t8Doq2fbfveE/n96OO7SNNB3gnxjBoNiNAg/6BVNpGbQTXcgvrA1
	 4cKWMY9re23Z4awqEAbZYKPLum6+SuoW3UkjAVJQbd1tXEqXbV9j9pHlHV1EYiIbRtn94
	 MIJZeVwrjnm85H/mtxF4lmiZQhSv/w9aY4rHmwcUKkfrsJ4aRHManAGql6CQM2h3OH//E
	 t6CjEWcuTz6vDlN1WIElhajegAUsC2C94FD7Oz1ppFLLutVvc0GksIdl/JOO2JwNSCA0e
	 Am1cNYiDBhR7jqUBr49xONtdBAiVwpk0gyqYXwUdJW4bmLg5rLbI1k91ixSYAGFQsUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mmhy4wwt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ADpELDJL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6FF606A32C
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 13:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF6FF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mmhy4wwt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ADpELDJL
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1S8B065245
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 13:48:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2OBEZkPuNM64UOSvSYxoKix/v5QWVoGuFG4qFIUNBAg=; b=Mmhy4wwtvxNXinfj
	teTjarF25jIbBSvnF2yziDtmKn7mIx//TXe8UU1KqZN/BCr94497wQD01iSx4Cqk
	YjFg+9LF5K7HM6iJY23eNfuPaDrf9ZPdGN26EBe3f886JVeMfHH+57SAbboJoySc
	E+itQ90C+o4KpGXpR7GSREv9t41DmbE3Fmg3tCqVzCsaJTj5p+HRgfR2Kqs+mKeZ
	aBgkUIjHX5FTwFRD7ImOxeZDyQqj47vZgpakBXtv3s3eKPU+ZEbPy3U9Nf1nnpQD
	NOxowbLiZrUv6A4fuct3YSIUhTzgL/V1qRUbIWsvvB3H+aI9QlP+dEWINewmdr8F
	zdQGSQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd52jt8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 13:48:14 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso1836151cf.0
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 05:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797342494; x=1797947294; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2OBEZkPuNM64UOSvSYxoKix/v5QWVoGuFG4qFIUNBAg=;
        b=ADpELDJLp5kY6y+9Fps1kdEwnBEQ4F8tLeZ0o7zFGgq5jOIwCLHt62CQlzmTnVlqBC
         E9NKLLvB9uMm6/GSMAwm5ZgEiPwDDuPZxo8IIAuoodwmf7TRUrfy285F8unh3d/PwAXT
         Mie+fP5nHjcwyZnWConzZe5IFDlA8SWjPKzoPzSD+gKWOyhHafBkv0v4yB/aHAvdZBVR
         V7mvcA8eX3qTXjQqtceD6YJOWOdHOJEYLQJ788M1jZOkM9A8LOrGZOm9etAZsmEwP2wR
         Ij6aNIxJYr1Usoiwygd2vtJ0uYOziPmhaSzusx4FXI1PtveDcxAUe5cLRok1nsty4IiJ
         Xyag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342494; x=1797947294;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2OBEZkPuNM64UOSvSYxoKix/v5QWVoGuFG4qFIUNBAg=;
        b=vNSjw0O7bwRSYgmsbi1RmjicSiICh9W14B2yf/NHbWCV1zuOCqRbsIsKcTVsrVNkdC
         KnHM9I+PcGgwPPso7fGTFbRs1c6ipq0S+D+JXQCyAaoIpwPhyaNQvQo/oyjBvdfmSKtN
         YTnyaRwY2kqqtDRURQIbIR7/7i4lk8tipLBOLeLV6RsJs9YtOS/ItnGMhLGrjQ6QOzch
         g2snnIDHVIvTjhwnxAUkjlUerfX1O+B2aDCe6GKvIMyB3IpZ3gbFoFZheIfsjOc6Y3an
         Gyg4gYGqrp637+BWa8RFfnJpai0vyv690T4G+koyhINAhnAXW9preXM5OOs7KQ1M0wkB
         vzlg==
X-Forwarded-Encrypted: i=1; AL+hErGtfWpluLHPp4slCMftesaie1lbW7HD2MiohCIqEb5z05bHAJ36+ATovdIA/OePkLHYhROIdBxxN8s=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0H9dGYrzQuRF6wLbCHJzU5WGX9piVQO38PCSgbr5qrLiNF3XP
	icnLTsvWtjSyZJGzziHjQiROP1CrBJNURifb5RXcfxojTddYqpURoRK+T1sAZHNSOugRL9vMUUb
	vMi/6W9v5GVA18lLVnNqawSosZmPMWAUbKwYfQceVgzsGSS6RstKBwnjpNO7Wlc0=
X-Gm-Gg: AZFdTZd7YzFO/WWdfkf7dfnqzkrWJ+bFRTaTEOwsMOW6/ZMBir1n0+s2m7o9Y9DtbZJ
	yueySCjgHmZ/9tFrdnQCnhUUXdI+HGJQIB24GM99YzRnNiguT/BiyJ5BsK7RyCaAGeN9R9zwahH
	BN/DZHS2IupRWJS6DWhkM4JB0Rq8YMuO7l3SJdU0U4YvsGQPEWc/7lG70BtaD2s3Si827P/WKnN
	UJPJ9etnUmyi/K9P8cMBLGe87HiKLb6UmURQG5G+qgsi2Zx/ZZ5+BM9V4YmNio7YxqB383sncKR
	cvSuKVze9H1/NgrYlN2HpCPsLWyb5UFkQDgQ1Y9YpnoATduiFpOPjfLngmkj4J+OeneUYgktSky
	tE4nV9biHELCm7F/gCGUYGWG88uH0VLQ9vw0etMW3X5jhlzRyR7SOfJ8+u+qOmWqlkN42zME=
X-Received: by 2002:a05:622a:4d87:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-5602ff82c0amr47301671cf.5.1797342493906;
        Tue, 15 Dec 2026 05:48:13 -0800 (PST)
X-Received: by 2002:a05:622a:4d87:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-5602ff82c0amr47300791cf.5.1797342493211;
        Tue, 15 Dec 2026 05:48:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f8989sm63006666b.14.2026.12.15.05.48.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:48:12 -0800 (PST)
Message-ID: <34edc425-c763-4a1c-85e6-249245991550@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:48:10 +0100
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
Subject: Re: [PATCH v2 2/4] usb: typec: qcom-pmic-typec: pdphy: send Hard
 Reset as Hard Reset
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <cover.1796989190.git.vladislav.poplavskiy2004@gmail.com>
 <cc2eb0c8ead0dfcdc0738d05f618fa4cf3375b7c.1796989190.git.vladislav.poplavskiy2004@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <cc2eb0c8ead0dfcdc0738d05f618fa4cf3375b7c.1796989190.git.vladislav.poplavskiy2004@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b21451e cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=I0SyjkyEs4GFvjZwbNgA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX5Pa535JrixPn
 NdzsWqLWPpl/6F6JDQQ81b2gswfmufmYhceu/WD4Cn2p0NpE1Rz8sqBs1zmFiKrXrwG+4zvxo7a
 5gPe6AR85bMAdNQvrU7AYfpzYfBVmPFaLw2bfR00qmnJOU9V4kcRaq5+3p6XXxgTIvirba43TVK
 LAd5WdCikR1GQM5v8eHcGUR5SZBNIgGsN5ox8P5SNT4o26IFIJb7/oBrhxpvrSamkaOpkPpF+r8
 nqOLVJMGzWMGGjpGu/MtOs8kD7nb0/Ir+l4lNyUiOEcVw2qZJGKTqx4bF0eVkJcEp265NdVkQA+
 tWRHHytb93g4CObIJRIuWpQwsd/jnEfWOkZRcmkAUY46eWDJbfgtlOSwjRpVVyerqdLR/yij625
 tbE5U16nm/GMouKl0yQqr3IZdLD8RjQEGqIkz5uLRfL0F2ovWPtznGlvlrBJ9jtlLqtnDzDktI0
 iBVIVSTwTHCc9ySvzww==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX/FTlAliQ9A/A
 kb3n//Rt4stc999PbqjvzZXC8NSCWbuEfi3SFriFp9pVMt5oTNCaXvl7DCldikf7y13g6npy1Rc
 +RMAdZ3qvQcykEKMATiuak0CFiduCHA=
X-Proofpoint-ORIG-GUID: IXQgFt2uZbbgE-EPcWlNDdktT1GqB27v
X-Proofpoint-GUID: IXQgFt2uZbbgE-EPcWlNDdktT1GqB27v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150054

On 12/12/26 12:19 PM, Vladislav Poplavskiy wrote:
> qcom_pmic_typec_pdphy_pd_transmit_signal() selects frame type 1 for both
> TCPC_TX_HARD_RESET and TCPC_TX_CABLE_RESET. Frame type 1 is Cable Reset
> (TX_CONTROL_FRAME_TYPE_CABLE_RESET, defined but unused); Hard Reset is
> frame type 0, which is also what the downstream qpnp-pdphy driver sends.
> 
> Every Hard Reset therefore went out as a Cable Reset, which a source
> ignores: when SinkWaitCapTimer expired, the sink sent two "Hard Resets",
> gave up on PD and stayed at 5V. With an Apple 30W adapter on a Xiaomi
> Pad 6 (PM8150B) the adapter never cycled VBUS before this change (no
> vbus-change interrupt) and does after it.
> 
> Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
> Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
> ---
>  drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
> index 435e076..35c30b2 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
> @@ -199,8 +199,9 @@ qcom_pmic_typec_pdphy_pd_transmit_signal(struct pmic_typec_pdphy *pmic_typec_pdp
>  	else
>  		val |= TX_CONTROL_RETRY_COUNT(3);
>  
> -	if (type == TCPC_TX_CABLE_RESET || type == TCPC_TX_HARD_RESET)
> -		val |= TX_CONTROL_FRAME_TYPE(1);
> +	/* Hard Reset is frame type 0 */

Let's drop this comment

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

> +	if (type == TCPC_TX_CABLE_RESET)
> +		val |= TX_CONTROL_FRAME_TYPE_CABLE_RESET;
>  
>  	ret = regmap_write(pmic_typec_pdphy->regmap,
>  			   pmic_typec_pdphy->base + USB_PDPHY_TX_CONTROL_REG, val);
