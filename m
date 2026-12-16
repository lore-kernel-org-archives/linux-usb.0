Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415369;
	b=e2iTPDO17WFaMFKL/10Ab3pnxOxgh+EkceJTpTRb6H4YOxZ/6rCyM8MlQtynldNifVrT
	 2XEG08PnB/2Ry9CPYzIXFOgqr1g2laI3o/4c6qb/M5tue2PRhRN0aITe2M0KV8rdRNiEa
	 C7jmVSnpSzqHv76WfdUkwL4iFCPt7VFSH+YYtXRV0hof1D+UJxaUQWsz2Yw4YNCcxTT45
	 Z0WVzBpiAfv0gtFjDK81H7t6yRdOzU5CgLKC2wg9PO/QAuwmx9gvY8z3X3yNmaBb07D/x
	 QLNQJeJI7Gp4+5Bb9RFmWnLDn+QTrBIIJkQrU34PT8yy/EFqtx751wgIuz/r5AMetng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415369;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NH+WQ1+RVBxa0jN3a2sqUFgvPg2ciPjH1kG0Aqc3zN0=;
	b=gxyx02jwTbwLuWdG8FVzTjoYft8FwdYfo6LuLRAwQjVXVpejcUyotO5B/gKiJ7KW/YnK
	 dCsf7YEhRS5fPemlU9KRca2Z42q71YJKqruOhjmyKO122T71NpxerdNWkM0rqkVo4d9wA
	 XkT0eEiKWcnf0y8Hti5E3e7d8rEeYmyLFzNZ9UIDHfBToRDOE1LWZNn8byzG1zHKNGiRr
	 O+hdbYjZmzSFnDqqUZO5cGWFlXa9ObKwEzc+0lbCdTxcYvN5nuFMGDwZyTn1d4NBK3Axq
	 vSUpvJXqqnfTJf6GqmtJVXXkqiXsPcV7JEJ7SHYpH6RcoJeLZk6jHHdxVDcFtXJ8BfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eV+kCCze;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AYjcbzlK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6859606A321
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 10:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6859606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eV+kCCze;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AYjcbzlK
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8a0rh2965189
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 10:02:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NH+WQ1+RVBxa0jN3a2sqUFgvPg2ciPjH1kG0Aqc3zN0=; b=eV+kCCzeJiY1ASD6
	XnMZ84RBFFgJzALtOWOs45gvpvT2Gbw0GMIVdZV/c29KvoN7HVB39ol+XyAal2S6
	Q+8V0iQ0DKyQy2UwWvLevyeOsV+IU/OPPcTt51u8QQf9ZS/jwm3Otq16BODywK7h
	hnRgcf4Bpoq6NmsETpJsY+CFS9vI9+PDboygCYozO3SYuGaCxWPqwHOnulpQ8xuK
	PjVVZLf0DRowsjNnV+votpc5flGiviXn3T4oa94Zw2UfFw5Iz+DQsIpyGDgqdbS+
	48xi5Yw4j+yFMMp17NuoK9tQcYOnJUSc0HDrlNHuCISIuWTriw9XpWN26XZBVYwS
	hVDDqw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a8d0r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 10:02:48 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a17e55fb16so8644241.0
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 02:02:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415367; x=1798020167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NH+WQ1+RVBxa0jN3a2sqUFgvPg2ciPjH1kG0Aqc3zN0=;
        b=AYjcbzlKU3hUDZQiKC/z3udnPYkgoN5pr/cLAhYGHYMk7OsznC3d52hWBakCBnG1KS
         qZ10k+rU5+GvFr8I5RJJw0sJw5KjuI1Sby08vzgdTiBzs8JVW7WnrYTqwa6VO0sLzPl2
         nJtq2Hg+8R9vBjpjDeR65Y4aTPPnxBdxM/k2QjO3oWSLHaTymdDwgvEZf3jBl5Q3H/UL
         lfwhD7vdRGlRqoRqHNC6Tw3Kpim7iX4qlbb+V6GxLeYYp4PebR+O5BFQMI+wNVlhr/eJ
         s2MuD9Kx2IliHvvtGQsjH5yLpNYHmk1jdjgX0h5eyM9uNxnzyN+kW181sGkqSchjHNr5
         CLkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415367; x=1798020167;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NH+WQ1+RVBxa0jN3a2sqUFgvPg2ciPjH1kG0Aqc3zN0=;
        b=tdNL3imBRGAaG8td8ZIQ9iC2QkHsbuFQW8vyTyIZ1fGnNfGkHvMDDKAQ6HbSXoMl/S
         0KJOQd8/0DMRL4bNqTLv4OFUY8jwBbfGIvZQA/KidBQrwDZ63BLkAClWO959iLnHKeDK
         QZy0+pvM4ObwvJLKSCUBDb6NyHePNkkhUhq0luwmFslFMO4VxQv19IREfcPdLRdr8a2Y
         OvPMe7zWMJGQhFY7Ubi6EtpZ0rmc4e4/mV+LOF5Te/BMcPrTdZvqGHBqoOiqm3rAaK9U
         CwO7Wrt2hnv1KuuFyNNdJ2SOrB6/4Mm+vyAUSsxp7AiQ+qRi5Peu7CdmAjRqHBvPl0gi
         50iQ==
X-Forwarded-Encrypted: i=1; AL+hErFa0kE17Y71D2KpFzU/3UuIxecjKZNNh05lzRfbOq8Jg4W2GnJ3SC/vh2aKPGBL9OpIQixSzOrLZrw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjQFarj0UulHg9cgOiMdtTasiphyIJKwhGEt5ozuBorohV5zjF
	NmYsyMwYGfWK+HHCS0u+YjHYO+plN76z7qDbXmfN/M1Lw7wxel3884RwXCIQEkB/6o+hNFi/a6p
	98SHlv6gLG2zTumW5oaKA3ykhHb+K16MpYNUxRg6t9An24ubL1mXN9FiWUnvl6b8=
X-Gm-Gg: AZFdTZcd2H5Key532qKTcQ3FrdWNFz2Toh7bjvs+mQ9dG9SjxqjTKyVQ/QLBXqArraJ
	8IFm3WioGa+xDSU7DrVhHOmctP4N1N/k6JqYR9BJEhYMVVgJ7K8SYLw3fqWgVuJMKLX2GT0/UUK
	cXRrgWvneg9LgquLsOwV8XMkIeOn6H57VSjp3OshG9opvJj5iDUkKbByDssgHNPlCD5g9d78FkW
	UVihF6in0dQg7q7F2hrwdjjRYQ9UYDM8UsZYWyB8Z1+/ighe+H7y+1QXZjFqROyCT9PF7BC+w8I
	WO3FfPsyPxjE+WInjS57GP8V/FQ7Dmv1NNx0vllVQGzd35WT4j4dKKEc8+H50XhVRYPv5XNH9vB
	ZGU/oVXH5sNX2xcde+HBfskuZYTRx+6Z/wwN0KfaMyjG0/wN8xBA/+A2qBAxD1YuNwT9ToWXgsM
	9x/dN1oQ==
X-Received: by 2002:a05:6102:3252:20b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dbcfb81c8emr928786137.0.1797415366919;
        Wed, 16 Dec 2026 02:02:46 -0800 (PST)
X-Received: by 2002:a05:6102:3252:20b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dbcfb81c8emr928764137.0.1797415366340;
        Wed, 16 Dec 2026 02:02:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7cbasm1698465a12.32.2026.12.16.02.02.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:02:45 -0800 (PST)
Message-ID: <1c9b6855-f054-4c6a-bada-4fe44920701d@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:02:40 +0100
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
Subject: Re: [PATCH v2 6/8] ARM: dts: qcom: msm8974: attach the CX power
 domain to the GCC
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-6-f0ecf46d43bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-6-f0ecf46d43bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b2261c8 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=-fDpiLDfHT6FIZDXnaYA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-ORIG-GUID: oZcTePvp9WWL6Jtpu4FZD6xfetADF-c_
X-Proofpoint-GUID: oZcTePvp9WWL6Jtpu4FZD6xfetADF-c_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX9MBagGLJvVml
 qQL/FvV3YB9wlpbDb5+L7F369zVue1wPON7Up2FLXZaunJi/tAxZ0F7ZZ4QjuN5nQ3TM0ybeJ9+
 JG80yJrrTx3iwUrPHRvZlPCNHk0NMvw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfXwA5MfLJ8qd1m
 wWy/yL9qrG54vVR/Kj3oqvVpMRBD52csG9lGbv4oKYPDtF7yPZHbzN7909Ovgo4gVa7GuAhjBoe
 IDt6aUVePEm+OOKnMDaZVrz4gqKl3Woyu3Q0uyHe8NM00f7KKT1hEnFHSCBt3Dol+YELxaPZ8Kw
 BVq9a5u39/z81j+ZB788LAN/JhlWVgZoBytqkjJ2jTevR4MNtzrmepUfz4OIYCvtmHgCVuazzOs
 a4SjmEFlisLbCHkqmWs99t2mgxhWfFhaJb2fllx8pJDFcm7Gf+4N84h65SJjGEkAwyPVAjdHHAM
 EIdtyL21qTmU8spVEwN36blKdU0tJfKiuSnRfy2TfHfIb/pc+zydnEnKjwViCSdFbayJeb+iiPB
 v2S+iUWbyyGbh0hDRSNaCLEbQlHJ8RoghRnz140nEDnRIQVv/Y8n+37o8veMzhflDO8IN1SKGhu
 Uj9s3axQldV/dKuWctw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160039

On 12/15/26 7:51 PM, Dmitry Baryshkov wrote:
> The GCC power domains (GDSCs) are supplied from the VDDCX rail, but
> the GCC node carries no power-domain link, so consumer votes on the
> GDSCs cannot be translated into VDDCX corner requests towards the RPM.
> 
> Attach the RPM VDDCX power domain to the GCC: the genpd hierarchy then
> propagates the required performance state of any GDSC consumer up to
> the rail.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> index f427c92eebb0..4c7a46e92d13 100644
> --- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> +++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> @@ -1193,6 +1193,7 @@ gcc: clock-controller@fc400000 {
>  			#reset-cells = <1>;
>  			#power-domain-cells = <1>;
>  			reg = <0xfc400000 0x4000>;
> +			power-domains = <&rpmpd MSM8974_VDDCX>;

made sure to put it in the weirdest spot in the node not to
match any other file ;)

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
