Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602890;
	b=EPYkPnbH+HUoTvIbJDMKSx3NLyJnxglGpdF16K/tqpu5WZz8UwlrGQxMp6n6Pfmr1FSX
	 v+8dgPksLmO7uObp4JaY0MKT4ZxycXShXLiJt3X3Xj2r3gjuEYAp6m+ESfl6/tN0eyHE/
	 cz4cd2wS20w1pKGLlAMXZugXntsPvTqHOKV+F0z9r91PZwy3dHtb8J8+kL05LXURgytnZ
	 rnxpVFG8Fi2RJZAlmEbwF/xvOz/dyHgm0TCXk2O7g2OfAyLqlQ59CVdd9bSdRTOtjH0B5
	 7URKzgHavuYzMKd5RiEYfC4L52AtVrLI884Wum7uOVLuZhENZFOXqGj9W244HJDfRMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602890;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zIg1z99IK3L/c1HH28GpgayZ110Dr2UP04q67OWXn4k=;
	b=O8/1gncsRz9WBO9GwLYVpAQ7FClOfWT9dAuIxIlBjzr3angpsYAGHAkev6lSI8COShzO
	 7Zk0NdeBrnJOocNne65olGdPa1kVB4bxisz+yycrMwk7elOqpwyl56OkOkyZ0QuaMt74H
	 Cuy6VTAW61TAeb2kLbcnBT1MN7roOZg059rjaXB1LJC/sTeQE0sr8g9wMuL41BOjs4NLZ
	 p7A5VkOfe3f1V70l+C9JWu1KqA0ZFSv+8zLwLNiD7//Kw5TU7a2pzX738dbhMGJBSEb9W
	 VzVwTdrWXg5wRz7LNEtvRZbMlOOmQR82zOUWkcx9jUrPny2AAmPPNNDPI/2CKWKXB5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YmWEpsDy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UxqyOJxh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C33FD606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 14:08:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C33FD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YmWEpsDy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UxqyOJxh
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBftOB2436787
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 14:08:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zIg1z99IK3L/c1HH28GpgayZ110Dr2UP04q67OWXn4k=; b=YmWEpsDy1ktUDgEh
	T8OpxfAPgTi9DBhIwYG4p72ivln7/BIl/ZUbfh5M5aumrkU8yvAVaHHF2gyTzIeL
	sQXo+r2dH72WSyEzigiz+UK/Al/YOBQuZ45clbbugYCAbXzcXbODCNX+iGbsw3oh
	SsUgJ7KeA7E8RjDTl/v9DeMPR3UfBjlWelH94s1VDT+ovkArgsjxYeYxJ0jXvCj2
	UZk19HrufL268mWqE6OrgP6yl6oWs+lx2pMgpy/zpcsSkNUMiaUXZc+CPuO+MMX3
	8bARkKcFaVXqtGV7/KYBsGZl5+tDmOAsDLuib0EQ5Hqy629L5r0g44/Q3xQ8uPJQ
	AYryfA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2yg6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 14:08:09 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99f22dec700so35695241.1
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 06:08:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602888; x=1798207688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zIg1z99IK3L/c1HH28GpgayZ110Dr2UP04q67OWXn4k=;
        b=UxqyOJxhcJT15vjyX7mJDLwqb/W1x36Hf4lj8OzrEqq0X7ocUx6oeSYLgyEO63/rD9
         IPn1W1dDEOl+0JINJsk8LQufQtWB3KSiwCd0EMnXFol8FLjW6t8sgu98OfbM8Fw+D7qc
         PCcQBaAS4F6+l4zMrHkR6Cs4Xhp63fsY1vpQ5ygwXEY/AITAqcwIXIW5jjy7KM/V/whA
         kMOVgHtY3X7IEQ+RS5Fj3ZC7HyomwtsSSIY8ftTx6V8ReyHaLGXutW/vzthmwNDmpBWw
         vC5XWiZBJAw5CBwtDUcb0UMDDPA6DzcVWNzVQXDLsnrdPgOpW/4UFtJBxhnprS1bA2qH
         xArg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602888; x=1798207688;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zIg1z99IK3L/c1HH28GpgayZ110Dr2UP04q67OWXn4k=;
        b=O0CDI1U8DpaH0Gy6HPFZcwCP/wcRvLXChnq4BqiwBgKfVGWfRH3Pr44ej0o+m34AeQ
         v7hwDMi/RHu2aGWEdypb1TkCEuUG9QXqO42K1VKorPd1res0ZdP6LidjgD0wOr20wVh6
         V61Rv6p4ReB/OSMEWzymXH4VfWrdSB3rlcGOBB+5hOcFQzPP5Xt7msDQ7krwUfubyfvd
         f7wnS8bROKu2C5z1DCAnXJY2uRzbl8ELxP6GQvxwLbaDb8RVcRcQDdxWE/K9W4MvzPHL
         TrARzMqKMp8/qWrsRDe9il7avf06vxjJXsgBF57TSvuljDUrCEdlTB3pXcgqZQxMF+Tp
         BOSA==
X-Forwarded-Encrypted: i=1; AL+hErH+Yp96H8CjYi0H5AQXn1JKc6/ct4wsZK/Kr9nbbFyQiv1mON3bxlx0l8KQhG+Px8WMfi0iqM/l3W8=@vger.kernel.org
X-Gm-Message-State: AB4q+uESKSXFrIR2Ntbqw4tkrYl7liIZJRFElWs+iIQRolTQQJQ9+ZPG
	BkDvyuwzDkIQ+TkHNCCnIHUc6vfy2CQkTgrByZclxJIQXTEHlImiM7UYkLPRjvpOouXfk1Ckve/
	56n0nAbEw5UQDelfmkOAZzb+N1nCfJK9thU0ijkqc/eRWQu9KWY2oIL5DbRMK/NQ=
X-Gm-Gg: AZFdTZcdl4KRex6WAxxqmRSHueAz6vFwllKU3g76vNzWdLqHVuIR2AVlUV2yIFlO5Zo
	Z5u7KHF/sx962U7EJEjo3GuAuqR0gy5LE9V/FNkEiUO6FR5VVfCsfacsnVYsrIrx4B8iFsK/eYL
	nYarGJkkT0L9CO+v3+NaNYpM01O53eauj7ocUK908qP5xRKdtJO53OA+LYFwQ/bmzlK3nNL6qJs
	NGOWtXab0WftpAqvVkKP7k2FKqTnmGNJstP4L9u4cij8E0wmYBj18q0C3TWHRgejzgteyfNmg+Z
	i0tcN7q7tlmaAtC0Gt3ikpQC9rd7wmsGcHkLk5UM0hzRZ6ZNlj015tuNCwQxkvJiLc0XeVC2oz+
	Lw/RZ2wOryxVv3lqlYMLOLQ7DpN/yGjrBxh9pGJR5OeJdi1NN6Vc1Y+iZJrHtIsXYWfZjnKYBgS
	vnKz+c4A==
X-Received: by 2002:a05:6122:4a1c:20b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f1bf8f8afamr2931118e0c.0.1797602887978;
        Fri, 18 Dec 2026 06:08:07 -0800 (PST)
X-Received: by 2002:a05:6122:4a1c:20b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f1bf8f8afamr2931051e0c.0.1797602887394;
        Fri, 18 Dec 2026 06:08:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf0absm264028666b.57.2026.12.18.06.08.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:08:06 -0800 (PST)
Message-ID: <98a78821-4403-438f-8d03-afc70033b3a7@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:08:04 +0100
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
Subject: Re: [PATCH 4/4] arm64: dts: qcom: sm8250-elish: describe the board
 keyboard MCU
To: Jianfeng Liu <liujianfeng1994@gmail.com>, linux-input@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Cc: lujianhua000@gmail.com, Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Rob Herring <robh@kernel.org>
References: <20261210025628.3190701-1-liujianfeng1994@gmail.com>
 <20261210025628.3190701-5-liujianfeng1994@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210025628.3190701-5-liujianfeng1994@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b253e49 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=iW9w0Dh6Rr2iKeqXR0IA:9 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX73tdGi1WhDm/
 gt32yDWBY4uJof6+TxnnS+Vv+iBBlxinQCWRb9CEKgSSvOTaFWKqdbxY6WLRssjtxI6I5FXlNSS
 VofDUG5QxP25CN4XVZraAAILOBQmQDpbvPZsZNOWofC7yB85vg4e0KUYq+m8gNzx0zQNbywjJl0
 b41HJY/4ryCi6A0AOlg1g0f5TcEkzuBKW3Rmy3ZCv+XhdLoeaysrI7HJ/Rjhdw1L24Gl55IxCFp
 anKdet3vp+VOvo1CWcrwgiaxg1lGXbPUSSV6yD1oeShaUdsj1J8ujK/yjlvoKUXoEUTgHG4GAB3
 THDTS/L37+rdyaWyOkUf/1VOgDfCDoAG9eW05spz7Xy38ZjFMHkIcjH29Medm9AVNApyMYgaH+I
 jQ8vPfG/iWl1yzoGcwppjxiTxPrzMAtzoBaO4sDERJJOyz0EMCK3jx/Saas1vki5tznEiJmk/S4
 0RGwEpN38JipRSdgWIg==
X-Proofpoint-ORIG-GUID: rs8S2yIp6aH39DbSVfqA_4CWoWo78EcK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfXwohoxgRUCaT9
 qd+WFDqorYMuJuDjgRHsDahqG9y4vWcSxzen2OPi02Dap0eZ56EPbZ0706AHzs2pMpnBY0AxTDO
 Py3DC+g5bP28CIXIxhdtC2EJTij+Plo=
X-Proofpoint-GUID: rs8S2yIp6aH39DbSVfqA_4CWoWo78EcK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180056

On 12/10/26 3:56 AM, Jianfeng Liu wrote:
> Enable the second USB controller in USB 2.0 host mode for the onboard
> keyboard MCU, and describe that MCU on port 1.

[...]

> +	/* Both MCU supplies use the same KB_3P3_EN signal. */
> +	vreg_kb_3p3: regulator-kb-3p3 {
> +		compatible = "regulator-fixed";
> +		regulator-name = "vreg_kb_3p3";
> +		regulator-min-microvolt = <3300000>;
> +		regulator-max-microvolt = <3300000>;
> +		enable-active-high;
> +		gpios = <&tlmm 127 GPIO_ACTIVE_HIGH>;
> +		pinctrl-0 = <&keyboard_mcu_supply_en>;
> +		pinctrl-names = "default";
> +		vin-supply = <&vph_pwr>;
> +	};
> +
> +	vreg_s4a_1p8_mcu: regulator-s4a-1p8-mcu {

This is odd.. please find a better name for this one, perhaps
including the load switch you mentioned in the commit message

[...]

>  
> +	keyboard_mcu_default: keyboard-mcu-default-state {
> +		pins = "gpio155";

The pin nodes are roughly almost sorted by their pin index, please
keep that

[...]


> +&usb_2 {
> +	/* USB 2.0 only */
> +	qcom,select-utmi-as-pipe-clk;
> +	status = "okay";

Let's keep a uniform \n before 'status'

> +};
> +
> +&usb_2_dwc3 {

Please replicate

5b3529401d8f ("arm64: dts: qcom: sm8350: Flatten USB controller nodes")

and see if the board survives a suspend/resume

Konrad
