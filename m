Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796726495;
	b=GyfcSbBrnPcq8V28dg/CaiU3oIcU0Oyzw59WO+ZjN7Z7tqmhcstVw8L4kf5zMQuyuRqf
	 mLddxEhxcr9fNRAbqRa+swn5FHNQ9bUTTAUB8U0TLeKlGub595qi+4EqP01u5xO+A0NQX
	 wCDQWaq4/PfHko6zziaM5d59b1XFRRwosqoKdIejkNFHi6GyTKP00LUuTVM/zkFhrY3kp
	 Hdw1Gcsz816NZLoNSqn0WO5tL2mpK6cYsPNeKgrYt21iub9WJ49lT0ro6GTseGmntJfGO
	 OCTM8YZ83DXT1AHMbA85i8U6ODwZyONMIe99vRvR5air2FqwR8oGJp7/8kADvNvbqqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726495;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9Q7JOrOlv3Ep7so/0gdhWJIFst0lJwlkj8n4pfX9QYA=;
	b=lGm6Y3RXJuH6zgw6I4sAAlgSwBf0gPQRh7tTFflpHulmgJ8O0Y+WXWEs0nBFt/maYXd7
	 InPwdtvSGrJ7PwZtp48Hjui9C+HbWeTi15ty8nTXcjvEfSudmsSHJ7lIWLu+idVaer4Dt
	 6IkeXYmF+u6SHkkBMbdczL1KAxC2OusMDPBHdRgAwDzZHwSiGiM9iPV3omjVv7rLERCgl
	 xaBClsx7zDb5LetyTofxK3AlgieP7peQsEUopKQEGrjPdJfmUjXXo9fJ6VnYQGbikhl/D
	 No9UTyDlScBUym6Nz4NdItSQ/7jEDggbA1ycfy+76CFEBP4Stf0bUwtsjk5kxePAPug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y6CoHIf0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kgHjOJvD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A04606A330
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 10:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1A04606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y6CoHIf0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kgHjOJvD
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87OIqq1432326
	for <linux-usb@vger.kernel.org>; Tue, 8 Dec 2026 10:41:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9Q7JOrOlv3Ep7so/0gdhWJIFst0lJwlkj8n4pfX9QYA=; b=Y6CoHIf0Ed+XZx8h
	5a+kvYQ/e7Ntvr4g18P5pLCx7a+oF8/elxvisrBmaalX0npa2Ecb0HYum7vfUda7
	1uX6aTOcfBz8GDh+4I3+q663Sl78jS0OKM9FNcGtNqIpuIAi2UtA5GYmhTil4Ssw
	30rWIYu9FGvLr/HQ4aX5mHcVdeQ6bNS+tz81zJ60il/SoJEc0PEBQ89/tBW0luZG
	p5fWSiAwU55X1mgTmdd9sss+f9m87GWG8qrShsYEY3YNdH10UEcHfJmKwk8xMTob
	1E8doYvgirJxYtxNPs3JlwJsOyA9Iz/1Lsmtkrwphe7wY52VEpSmVcWtc1tdaXNZ
	gPkB+Q==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp8pwj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 10:41:33 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso1559122b3a.2
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 02:41:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796726493; cv=none;
        d=google.com; s=arc-20260327;
        b=gM0fpoS09m0U8wnQvzeMJMS8VBdtfe8gVrSJ0GmYk9QWYQGIUkRqg52btIVtb6ZRuK
         bLnR176bD0jdnOOSBc+ahqQ0eHyz1DaoZ+stLToH3lKoM9FKHjI4Yq4cW0Rq3VETgu+C
         S8J1SETId0/6IVbLQU73k+HqlIQbOPZAhU06m5VJPrQsMTxdA77EWI20ih0d/YHulGuF
         A9rA0HpVWthKpQJrC7AAVjwvwGnqREhfBrXJfhNhlJAmPX2rUOJeZN2OYtnbjYld4gJY
         FtDsz6dJOOGxgwNpGmvpse3gu501OOFMCxr7pYW7CNXloBLVK1QQf+KGjU3K9XsA2O9H
         54Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9Q7JOrOlv3Ep7so/0gdhWJIFst0lJwlkj8n4pfX9QYA=;
        fh=LlmfOUkzOCmiFMTgZ1HIJpVjXzne+dfxea7XlQ1gk6A=;
        b=cHLoZUJQO1y9WRH5YOmN3M1t7M54bwMJNtBU7MLQRZ1aASI011F/f8W8sRJPwLEUZs
         Wm8rMsVYSzNpqjXGgBYk3eJFsn91uOBCRU24tGFNoJbymVfRTt2uMAisYQDJUb/AqrGb
         wm2J/oTHY9cJt2apiqcA8p+WnmYnpt5WCeUityThHJeRiEl9lFsfEu3oyuf/RQIt6UvA
         PhQzbuZg+1Jr5QbQ/uLgQiA+BEEelY+v1TlzIVesq36gl5tp4WOJyMhzVTdGuONJ940p
         qcWVf769d46fMXgokIlLJ1VOI9AkZ0uQL2VHA+kYc7kQ9T0wHtrnbTo+M3POgDAVlaA5
         M3oQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796726493; x=1797331293; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9Q7JOrOlv3Ep7so/0gdhWJIFst0lJwlkj8n4pfX9QYA=;
        b=kgHjOJvDwJ0ncK3xWi18ranVJpmZ+fj5KxpL2tGoYoWT8nD6ZWhIARuU5AvlRK4rtk
         NowrF3F7PWum+Mb/zB5eNfUFg8Wc9dlp2LchaJCBnCKJknNI/q/MFcrOV1VWIFj0CN5k
         hO5VNhf1ekbpyWjT0L2Z8NMiiZbiy+HbaQpwDhZ2IEuocInq9Id2hNYHq84e3eYYYmIX
         UR9ptSSPPAXdjlYVUdAHZQJh278MsD23ZCGAHE3vJcZ80BOFygfgJBIdr8tVxgSor/5B
         JDvSk+O6/SOAzHs1twu1fSX8mrNzhiOsFJnc9q44fC+o8qUPXJonKzhwJbKCaHQ+hHft
         c1mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726493; x=1797331293;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Q7JOrOlv3Ep7so/0gdhWJIFst0lJwlkj8n4pfX9QYA=;
        b=zLsBpCqmBAltS1G91jiQNDVBsFP1JuoS43uJZ1e29u/kYdPF4nvhkGywD7BK59H6wN
         PIWGTfGYiVyYEdMWVyiQ0faAWygkdgzfQTswwbDJHkyAUpgVXZIPQvbc19S5Zc1hNhOT
         fXeVWToHl1XNcmcAJ667fNUJ8LMmECkLDr2fUzaJN7biqqfK1oL295D6s7fNrpMGDErH
         u7MgY89s8z+/HUYswHVSi542E+eaGEMWo5zt94DBIu6bmwkklOV2kguYL5FLJxJbBKmO
         UzXqNgCUszZO85glv6N28mGt2JZt48TGqJ2qaZjm0MvNHYiuy5+p8q9Z5c5caQTohXNW
         9JNw==
X-Forwarded-Encrypted: i=1; AL+hErGCEU208oE4YaIQU2xzBm3PGDKCOJYBHyLkCK8Q6BOJDzxN27FyvCpRFcWLPgVtJoX7UhGTMNkC05g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Kbggpag7unDYFo2FFzNBDATWi1L8VfEsH1cea1wWO/QQNYFLB
	v3FzS2/4EwTSBaS2mY73nXz3l4u0b6J3HU8w14OA4MBV7WZICzLINlmk7TEsVRS51qchOcJyfbC
	MCtuwt/xsE0Yo1m8AkP359u2tOPzs9ygF75aoXm2EAwSZbrsoBkiSjHtZUKDFMIBkTtjhLtZjj4
	hQfF21Zwx7C1nWrqSM2SJ1Mp3TgGt6dOBnh85jCA==
X-Gm-Gg: AZFdTZcKAUkRz8+jKxPI7vXI2DJ1yFp+FLYYSlnIIeKUAs2DGosdHVQHXSnWk5XcRpj
	HPg1pX9B/hmuXOkU/aTdjzfLLshFts2VTJNq38MCVNi6IoipKy5faqppYc500EAV4fnDJVZgyIy
	PRSRWtmR82bJnjd+wTeWcWDiWAM+cgOaVjtlbeD4GS4i2DXe6HT4Me0C7gDQ==
X-Received: by 2002:a05:6a00:391d:b0:874:705d:f640 with SMTP id d2e1a72fcca58-8de2e0efe06mr10937220b3a.34.1796726493081;
        Tue, 08 Dec 2026 02:41:33 -0800 (PST)
X-Received: by 2002:a05:6a00:391d:b0:874:705d:f640 with SMTP id
 d2e1a72fcca58-8de2e0efe06mr10937195b3a.34.1796726492611; Tue, 08 Dec 2026
 02:41:32 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-6-9d9ef2e48434@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-6-9d9ef2e48434@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 11:41:20 +0100
X-Gm-Features: Aa3M54pQAt_n3YY7P1P0gBdxHXv-L32CJ73Y6aoQ8hsrD-VY7earZpXagLAQBmc
Message-ID: <CAPx+jO9FfkW=2nVh-gAyAQ-PrVZWGg3vhU8eGFGomLoWgMS8pA@mail.gmail.com>
Subject: Re: [PATCH v2 6/9] usb: dwc3: qcom: Add support to keep GDSC On
 during host mode bus suspend
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Prashanth K <prashanth.k@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfX+ABDdb7/gmK0
 Vlnx16JAR2zNnvXjhSAn5Y0S2HU3QGo2LLNmZTzR4fvqDEKeRMbl62YPpMl0uI3dPt7Ge1YlM6g
 1y8M17Ish54Yjt2BMd5yOYUZNIyVMLE=
X-Proofpoint-GUID: sybYldSo7dEvmyVXg8l0gizS_iy99Nh0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfX+fUFfOho6pNk
 fz/vpQvwJ0eUdsNAbxx70sKtJiSXzF57AwrUdr9EQHlemJCneC0qWJ+JanFGtMuP5LaV1Hf/hOq
 ILIGrN0DI7GWHTeWCNyojVgtXExYWEH82Yck/1R5V7WX/FctLVdVKleACuE73zINfFq0VXRjuag
 y1U96OgxbWFfN5vHYg0nnR2+IA3mh/6u8OItus5oPOXBSpdWmGgQ2x3C6CGnxzllXS6QDe724/W
 OXz8Iolo6eq53xnRYqPHTpSCrhKbmqkGipGNqJHJtSfQZHtEOzJweDxIVXTdqC21r1emkFl3iD6
 lh5NtM+hys80U3hi1/SpBcVkJd+FaEINaNUnTGfNzxLakp9aVe6kqcCWTkKgQ5qlw+02ubP4vra
 ZGH+cCHKv59LEJ4XYVnFHwVKHJmzYIk6/1l5TW7AdMgUkko94Y8UDntLQpSDYlGd7s7wqqVqOoK
 BGQR46DyVMENgaEK+KA==
X-Proofpoint-ORIG-GUID: sybYldSo7dEvmyVXg8l0gizS_iy99Nh0
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17dede cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=rPNMpdDBTCUBxUi8fCkA:9 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080035

On Tue, Dec 8, 2026 at 4:46=E2=80=AFAM Jagadeesh Kona
<jagadeesh.kona@oss.qualcomm.com> wrote:
>
> From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
>
> When we perform suspend in host mode, there is a xHCI crash seen on
> resume. During bus suspend use case if the device is wakeup capable,
> the GDSC needs to be kept ON to retain memory and avoid SMMU faults.
> Set GDSCs hwmode to true to keep the GDSC ON during suspend. And set
> it to false to ensure GDSC is turned OFF during cable disconnect or
> non-wakeup scenarios.
>
> Co-developed-by: Prashanth K <prashanth.k@oss.qualcomm.com>
> Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe


> ---
>  drivers/usb/dwc3/dwc3-qcom.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
> index 850e377aaab6bca8f411f0bbb6f8dda5de8baffc..0b514a6b2869150807ffad28e=
f4c04da42bb4067 100644
> --- a/drivers/usb/dwc3/dwc3-qcom.c
> +++ b/drivers/usb/dwc3/dwc3-qcom.c
> @@ -13,6 +13,7 @@
>  #include <linux/kernel.h>
>  #include <linux/interconnect.h>
>  #include <linux/platform_device.h>
> +#include <linux/pm_domain.h>
>  #include <linux/phy/phy.h>
>  #include <linux/usb/of.h>
>  #include <linux/reset.h>
> @@ -410,6 +411,7 @@ static int dwc3_qcom_suspend(struct dwc3_qcom *qcom, =
pm_message_t msg)
>                 for (i =3D 0; i < qcom->num_ports; i++)
>                         qcom->ports[i].usb2_speed =3D dwc3_qcom_read_usb2=
_speed(qcom, i);
>                 dwc3_qcom_enable_interrupts(qcom);
> +               dev_pm_genpd_set_hwmode(qcom->dev, true);
>         }
>
>         qcom->is_suspended =3D true;
> @@ -426,6 +428,8 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, p=
m_message_t msg)
>         if (!qcom->is_suspended)
>                 return 0;
>
> +       dev_pm_genpd_set_hwmode(qcom->dev, false);
> +
>         if (dwc3_qcom_is_host(qcom) && wakeup)
>                 dwc3_qcom_disable_interrupts(qcom);
>
>
> --
> 2.56.1
>
