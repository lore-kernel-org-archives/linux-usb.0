Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796726490;
	b=d/+LCd+ZxomlPbKhjZL+E3ETzMgAs/9yhP5f/tO+2nrKG+CM/AmAwOyrT4E3G3KHw52k
	 RsUPClqGIVYqO2xmdEIV22kl9BgjqTpawhhX9/6mBaIjbwcTrDtm1zaB4QMmZStiMF7+t
	 V9KYEimv1HBZR71EBsPS9M14W/9FYj+qnuWLGia7A44l9WHr7lFedsi9x0AjomN7Z49EB
	 7ACgeTKmKdxe+d2SR/rULHdBSMDeDsrGEzov8SAAVx65LqDIw8W2YQo0EO1XaAlq+DvWP
	 YQypTDESOj2Y2T7xmo7e9tg/4CKPl9Nh2+CduQWV2NcDvCN/63xpgu92ulyjmPMLUoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726490;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2OUSdysvoDChZPgaeedtfrCKghebo8ciWYLP2SZWiO4=;
	b=yo+9B+PBySjm1zouzf8e1OrMg0/XQl0vZDdaJ5w9E5T6o0+koNyh8NFYbGeDhy5IGp7n
	 ZHm6jzhqz4KckC/+yxi+7aNVnVBCBgfpiAuqw5/YyKHMxlj4gLL5z9iVVSwCltwFB7WgO
	 pyWuE3cj+EtXsSTEhpQpTxgR0muNm9WJ1rOU4VRV3lMSzJUFHIgBBBcLeMNU0e6NZ3KJH
	 hoZrtNcb71767g0JPxeQQT+EGTuDmO4UofireYhEHmWsBZkCjULdNtvORvX3m14UDadnh
	 bURuOkBLNTKFm00nDbsZRotsaRYhN+4tGzs2TSypcNl0YIaHRgxP0FBdcfRL+RD+C8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZWBArLR+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WoDaPcZR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64489606A333
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 10:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64489606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZWBArLR+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WoDaPcZR
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B86BnJq956310
	for <linux-usb@vger.kernel.org>; Tue, 8 Dec 2026 10:41:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2OUSdysvoDChZPgaeedtfrCKghebo8ciWYLP2SZWiO4=; b=ZWBArLR+Xi0x6fpo
	oHhHN6BOU1t6J3x8Nado/qFUzHdq4BEkYfomiJ84bSUsU3Zeq+tfOLjpDBep0kRs
	NH3H0sNKslHujFqM78E7Glm/Lp4q0WOCFK0t5hGBZ85ZL+TNXegofmJUX8BH39Yo
	xPkbo1QlV97aAdTa79U2N2gx+fgFXebhH/xvqttu5BOLino1LQ2nkiogvOCotKNu
	DbLrJbfBXP2rYyKeYd2aXN+1iYgqDJ3Z7X2wuEh1HyyEvGBZEEtm1Kv9k87pq52S
	GNHhdHMjXrch5d5U425lyhzxZAgE2pIkS15QXZcvoRKMYGoJ5y9dnkgQDyrMUbUM
	SOubOA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hctq9a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 10:41:29 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdd97f89731so449668a12.1
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 02:41:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796726488; cv=none;
        d=google.com; s=arc-20260327;
        b=FOokufqdP8PKXuz53l7iIwwQ6rTKRHxZBfXSbs5wdwEg8tVGr9Xb428YCmM59lxet0
         4zeiiG5B6SOsDQ5ZAVxPMwoqTn9f6qg/L7ZXZ0hf+Sr5xqY4/OGIT8DRoU7gNpwxevOT
         dRkxULzIsxU5er1iFyvxK25P3wFIZ3BqBZxmCVQCZ4172wNx6y5obQM8n5phcS1iaX1e
         5fr3BLG4pDV0iM+Qi+LS/SXRCnuUN/FQDzlULHTV+PVH7789UcEmDYcmlTtRa/Ju0nI4
         EMHeVmwo3p2zk9AshJ6gZO5aDCHDHyyPbAR5DyLPlYaD33SX/JUqBzFlBmkadIW0n01c
         GQ6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2OUSdysvoDChZPgaeedtfrCKghebo8ciWYLP2SZWiO4=;
        fh=IbHcGwt7TBfw/sC+O+5xgj+14FNuoJPrwCX0i1w1JQU=;
        b=HzQ2rgNG7BxoyxFWTo4tqO48VgtawYn15oNQy/4UtwY5SFiqny4DAOQUOlvHFg4Gax
         whNAiG3/h96utKyldV523tbqB692Pb0PVq3wUQorElZRvkvSIPVbsQOQ4dcnukghRSN6
         Kj9OvZRrsQZc9a1TP8AJNDIl4vdw1Zog6Cr6JmkR/jtwBbf8fzuh1lD8STTS2SMirkdW
         Bh/3Bu3mhngcii0mc8edWi9tlZRF3iVyN660lvcR7/dH/dNGp9XKnJNjnyOcCM0yJIGM
         G04hrdxaZY6+87rei2vlpPCvE9GEtR3c/V6VleF+/4SdtR88hD5uodLPGNebw/O5nMQX
         R5mQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796726488; x=1797331288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2OUSdysvoDChZPgaeedtfrCKghebo8ciWYLP2SZWiO4=;
        b=WoDaPcZRYKfxcs9z06RSUJS+JWRg5L97YidevtUcfsA3TVAXOF9Q0kQZOIFevfqxZE
         nNazOCpBizUH7Kwc9uWX3ID2pSmAq+ShfaEqjfH8zcwxWz95vjgLQyY/KJg1c5RRgmoH
         g1UYWwHPXrgxo8Zqi6x80v25xbNKAM9qtJ/UlKfVpVL+9cVj402g6n/yQxo1+GUO138X
         9FrVCkkIcmWps4vrA+p4qG/J61x8uh9nIUweOlzf0DgCc6JIm6dXcHU7tiuIb6O4anvW
         8VnmZgRHJ6WMPyaVqRI+Gjha6dgknCOc2oIe2flAUIRCAbBkCwXJGaDrF24AiuB0VOiv
         SCsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726488; x=1797331288;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2OUSdysvoDChZPgaeedtfrCKghebo8ciWYLP2SZWiO4=;
        b=o3OZpQe9eGYmxBqn03H9BEDKYWcVncyLw0A0jxPTuhtIcvuDCgT7E5TslnibfysxiC
         n3fWw3mBPGWMQmJxBaLE2VMcfOhuXalguIvSXPjCaHcYtP0wAP+vqXH2Vk3l5XRToR6/
         CHQFGBVeztGNfeObvRDDZgDsWA65z86e3Df1hNLqE1xFvZuC/3zQaoBFVxCudJp2umsl
         g/ktMuBcuyrFutuOY9I71YjBFrHfO6IBzW0nh/oIstzPUGTexzEar9pBjbN8uZkhK0kr
         gA6c1+xuEbae0Cnbp0vy5OLshHonmVBE3zEw3rjHBBRMzXuUUlKgh0BHRTlIYHPmk5HN
         XI0Q==
X-Forwarded-Encrypted: i=1; AL+hErH3eRNQyCGVgyRXbSCKT5jX/La1ekJFYmjCyycbBsINz3DQ3cRglz0P4W21rgxL770AzKdmGegCFsg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdAf7b2NCZuP3JLJTiBB5D7XCJUid8POIpcwA6KQkHOkgvF5sR
	WYYBXI0jnPIQ+D10grbqRViRZs++aWJ8Bam1H596+L9n9rRoLTB8jD7HE+ft8wveL6sCtVZlYXK
	NIvDZvwrJIjNB6LSVqvXe2h+3JvEap03z/hN+Fh1FEtk+0KY24atWgSeOvRQtJyQ6PSWOUHkknF
	hFR0g8qEf5LNey+cnsLun4DjnZlTbtixIQwST9RA==
X-Gm-Gg: AZFdTZfQoiwh9/GxXWINB12ZtNlTjECXk5IybH9vO0EiX1QHuHi1c6YDQhkei/mDDg2
	V+xkGGqxq1EAPzJe0GNWak+kS4rFqvGzV1fqXGGxa+h2fpVZiCf6JoNW8xrJWiRRim5BXu7Tf1f
	b1mLXTyVjw494M0M3VSjEvJPkPJmgZM+jecJTMSibLASNg+sa6bCTDEMMmkQ==
X-Received: by 2002:a17:902:fd88:b0:2e9:199c:f800 with SMTP id d9443c01a7336-2f3fe845500mr16140785ad.37.1796726488142;
        Tue, 08 Dec 2026 02:41:28 -0800 (PST)
X-Received: by 2002:a17:902:fd88:b0:2e9:199c:f800 with SMTP id
 d9443c01a7336-2f3fe845500mr16140535ad.37.1796726487655; Tue, 08 Dec 2026
 02:41:27 -0800 (PST)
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
 <20261208-usb-pcie-gdsc-suspend-v2-5-9d9ef2e48434@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-5-9d9ef2e48434@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 11:41:15 +0100
X-Gm-Features: Aa3M54po2wWQmUc1KaE6FrbKxRelc_z_dqebU4nmyMk7ilGeoCpnZppYCGhSL18
Message-ID: <CAPx+jO8+JCNQ4fMqvGjrL6Gek8HgnUVA-Yz6JkBXBMhP1qzWAQ@mail.gmail.com>
Subject: Re: [PATCH v2 5/9] clk: qcom: negcc-nord: Register set_hwmode_dev
 callback for USB GDSCs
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
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b17ded9 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=YItbXUUC7HZeSR3BX0gA:9 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: Wp9wQaFuBiZgeOdKi6QlTMSeNWCy_KGQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfXyy5/wNxuwdu9
 eysix5edzpwzm7W6lt4h/r3T/nnTV5Jdj5SGD2DnFxCoMhcySidM4hS38PRyJ/rSW8+h7bNE/+V
 yzqqxexdFHP6Ha+lNS0Fi5CfQ05Yd7z8hSuhHNpZn/80WR1C7EVme7zzEZ24orLzLAZ53f9vQ9A
 fMLpmwsQ/nS3RqRDF/GWpqF2+W8wWmGUAW2Kj2qNiaxza3Yl6IPbdUE5YAGlJfvGeX+eKI411uL
 /aAL542nS2Z6Q+DCk93NTEv/3g1NbVwIOAIRY7b1wQNQL+aTL8khu9WGhA/ESnVNdvfmW/IkY/c
 weFTYqHzWglAXzGM9sUpnLO8cIxJMcQbNpQ+iqmgPbGkrGBHSLL0sZNghpna787nR/sTB/mNYK6
 6ZS3Jg2kP1ya6gG8e67Dr5NRhJVFhucNB87VaEx28JBASPFX0SI650R5fxbT1F54BlUAGstieZS
 ZFYBlzk9GxsvNo4biNQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfX9WGggOKtavlk
 lNBG3van4lQZRq+GNNRJyqWY+LTq5d5aUDsEM++cTcgJRbBMWtLhzolwHD3tHlp1o0a5w6y7t9Y
 /bwJHX5NLaU535SYwqNLqxZIGWrhy+4=
X-Proofpoint-GUID: Wp9wQaFuBiZgeOdKi6QlTMSeNWCy_KGQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080035

On Tue, Dec 8, 2026 at 4:46=E2=80=AFAM Jagadeesh Kona
<jagadeesh.kona@oss.qualcomm.com> wrote:
>
> From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
>
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB GDSCs to
> allow the USB consumer drivers to keep the GDSC ON based on the
> requirement in USB host mode.
>
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe


> ---
>  drivers/clk/qcom/negcc-nord.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/drivers/clk/qcom/negcc-nord.c b/drivers/clk/qcom/negcc-nord.=
c
> index 0e33737475d98f1c37853a5e234831d03dd50aec..78b5f551d61d7f8a5d363adb1=
f364135ffe1b3bf 100644
> --- a/drivers/clk/qcom/negcc-nord.c
> +++ b/drivers/clk/qcom/negcc-nord.c
> @@ -1711,6 +1711,7 @@ static struct gdsc ne_gcc_usb20_prim_gdsc =3D {
>         .clk_dis_wait_val =3D 0xf,
>         .pd =3D {
>                 .name =3D "ne_gcc_usb20_prim_gdsc",
> +               .set_hwmode_dev =3D gdsc_set_hw_stay_on,
>         },
>         .pwrsts =3D PWRSTS_OFF_ON,
>         .flags =3D POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> @@ -1723,6 +1724,7 @@ static struct gdsc ne_gcc_usb31_prim_gdsc =3D {
>         .clk_dis_wait_val =3D 0xf,
>         .pd =3D {
>                 .name =3D "ne_gcc_usb31_prim_gdsc",
> +               .set_hwmode_dev =3D gdsc_set_hw_stay_on,
>         },
>         .pwrsts =3D PWRSTS_OFF_ON,
>         .flags =3D POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> @@ -1735,6 +1737,7 @@ static struct gdsc ne_gcc_usb31_sec_gdsc =3D {
>         .clk_dis_wait_val =3D 0xf,
>         .pd =3D {
>                 .name =3D "ne_gcc_usb31_sec_gdsc",
> +               .set_hwmode_dev =3D gdsc_set_hw_stay_on,
>         },
>         .pwrsts =3D PWRSTS_OFF_ON,
>         .flags =3D POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> @@ -1747,6 +1750,7 @@ static struct gdsc ne_gcc_usb3_phy_gdsc =3D {
>         .clk_dis_wait_val =3D 0x2,
>         .pd =3D {
>                 .name =3D "ne_gcc_usb3_phy_gdsc",
> +               .set_hwmode_dev =3D gdsc_set_hw_stay_on,
>         },
>         .pwrsts =3D PWRSTS_OFF_ON,
>         .flags =3D POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> @@ -1759,6 +1763,7 @@ static struct gdsc ne_gcc_usb3_sec_phy_gdsc =3D {
>         .clk_dis_wait_val =3D 0x2,
>         .pd =3D {
>                 .name =3D "ne_gcc_usb3_sec_phy_gdsc",
> +               .set_hwmode_dev =3D gdsc_set_hw_stay_on,
>         },
>         .pwrsts =3D PWRSTS_OFF_ON,
>         .flags =3D POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
>
> --
> 2.56.1
>
