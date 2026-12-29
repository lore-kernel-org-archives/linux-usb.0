Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537684;
	b=Q2dklHm0gsEcIna2esM+KZDrkHWOKxTWnp8ud375fP1/f0ur4AkoCuRWc3jVyOYP+FSb
	 tPTTAaZKjd/zY3mSTQEc/ZpsrvRUdWjigikwK1kYvdGdupoLzPMIm2cMewY0rSIYcgDD4
	 gFLdpYBWuwYltB9+mj74sFIUNfIGnEoFQAImM1hrrj3xqiZJ0kAbRMuNaagpmhiuIjTlO
	 A3ED8MpcXSnXCA3OxgvxmleySYm9LSsxf+OZCRBV0Pl5H5H919nxiDXbRUf7p/UQg1wFN
	 Ffo9xEtsYkhRCO39h71ibLgLIES7N591lwiH5EOtxivr43XpeRwE6o7GPJUUkpz8IUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537684;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=67QJD6rJg04cGAhX/GBAOgdYsFcruzANVpn25Ql0hJI=;
	b=kf8KgWFjX637paJn/6QBAgIzaOW38tpOubdKBcYtRquGeUc88trXA7MGUs69yb1jIfNy
	 Y3hWfI3QhhOGbjP6R99OtdAj1AeZFgqv4oXPv2vOPLlKlnN1RC/3aL15h/UG3dh/3aqTx
	 roXk8ORp/zyd/ykOeaG2qhVYEi7OAW8tnxkMXLDFuyFvrnb8xjgxtl5k9iY8R2z2lDwhF
	 im2lRS8REUsIPRs5uXQ1Itowq24FPydLoQfJ28HIoAlOjp0ov3BcXckTqGw9rGFlCMtgo
	 67n7QRZo7E/jy7/aV9SNEUe78PUtFJszEEEz4bMMMk4bLlcwajotqefc9WrTiJ8f8sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GbuO67Uh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91EE7606A31F;
	Tue, 29 Dec 2026 09:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91EE7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GbuO67Uh
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kNiP3266722;
	Tue, 29 Dec 2026 09:47:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	67QJD6rJg04cGAhX/GBAOgdYsFcruzANVpn25Ql0hJI=; b=GbuO67UhaWViCUMq
	Zhx/YjHytcR4QE/u+JL2DNviqebEQOjeWHQgw5HxCda5ki/b98OZjhZgOn2v0K55
	MJqMg+l7jE7WPCXT9z4HHXgozBSXDK48PFrRDptak1iywYWZWJDG5yOqC4y/4KnO
	mnte6KkDS3S/V5cFRMVB5JEyxtmjc7T6SGXvORrvB1el1oEexeJeOHTmb7Mjm2Ja
	PZmAadTVSau+/aOJv0rtF7OwkIHYjGMiWflzau0SRu0rb4e26/LsTp5IWd0sUPIr
	e5ORmU3ke7cKLMTQ3ZRvkeRlI2/lF4XGixD6QJAwVreSqyfZYxQy6+vxLZV1Fjum
	j+9fNQ==
Received: from apblrppmta02.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jv8kp8cb2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 29 Dec 2026 09:47:57 +0000 (GMT)
Received: from pps.filterd (apblrppmta02.qualcomm.com [127.0.0.1])
	by APBLRPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT9lt1t2631753;
	Tue, 29 Dec 2026 09:47:55 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-kotarake-hyd.qualcomm.com [10.213.97.140])
	by APBLRPPMTA02.qualcomm.com (PPS) with ESMTPS id 6BT9lsaM2631676
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 29 Dec 2026 09:47:54 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 2389607)
	id 91F51B67; Tue, 29 Dec 2026 15:17:54 +0530 (+0530)
Date: Tue, 29 Dec 2026 15:17:54 +0530
From: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Subject: Re: [PATCH 3/3] arm64: dts: qcom: shikra: mark Type-C port as wakeup
 source
Message-ID: <20261229094754.ib6jdx6cnn6btmg7@hu-kotarake-hyd.qualcomm.com>
References: <20261228-add_wakeup_support_pmic_typec-v1-0-620b971aa401@oss.qualcomm.com>
 <20261228-add_wakeup_support_pmic_typec-v1-3-620b971aa401@oss.qualcomm.com>
 <179846281453.103090.17697855941676714357.b4-reply@b4>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179846281453.103090.17697855941676714357.b4-reply@b4>
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-GUID: R-gZbEd4ZHtnsKobYudw725QOsLzfm9l
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAzOCBTYWx0ZWRfXwVasiLRl4L51
 RZheITMn55/GUA49YodUoBcGUEZ7yQd8uF2ci9q/Kxmuft87ycMPLLX3fAtjashvifpGpPyFJwH
 R+06AZfaGG9gyKtnK70pV3aNPoz9klI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAzOCBTYWx0ZWRfX7tuxCa/DApC+
 EE6GejGbKnnClQScjan4U+yd37IMnqxRZSHB+xY7ULrIkFt8y0jj/DDN1CK5INpzFCXDkw+xgsI
 gGIB4DvWQZsXSWLLr2PuoOYGNYiclO3T5i7xdYWlVfzSQLaZhB5Y1YFn5UW0eSHDicOJjNBWUm5
 M38YxGSmz+Qw6VIlYcbvIQpGVo3pCfzljds77BBgz6WFmpWlpp0EnhJRyEaO5uwog1kiuFm47/d
 pxBKsOmEnUEaJiGrIZbYtKwkdSNLB7tNjDHUdKHhzKflzYgmNjSAaFDDTdytUI4OKKV9mUZMEUP
 VzHWGZpOEfA1TUv90RatSr+YHC0g9E4vicT/PWuQq6nDihIRk+qmnFMZfxI9Yj2iQgQWL4njodE
 l5Z6eWn9GmDPklVlXWj8YtgyttGBwP/JRcyq9Nr4Vnxud1ENqfUBoucfjZFDUsbcSghw6yb6xrg
 sTLIVkAJseDRL5mikOQ==
X-Authority-Analysis: v=2.4 cv=bZr+w+PB c=1 sm=1 tr=0 ts=6b3381cd cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=cvkIAndsesPItZf4CQMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: R-gZbEd4ZHtnsKobYudw725QOsLzfm9l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 impostorscore=0 phishscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290038

On Mon, Dec 28, 2026 at 02:00:14PM +0100, Krzysztof Kozlowski wrote:
> On 2026-12-28 15:29 +0530, Rakesh Kota wrote:
> > Allow VBUS and cable attach/detach events on the Type-C port to wake
> > the system from suspend, on Shikra CQM and CQS EVK boards.
> > 
> > Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> > ---
> >  arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts | 4 ++++
> >  arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts | 4 ++++
> 
> DTS cannot be combined in this patchset and must be split. Don't mix
> patches from independent subsystems when you send something explicitly
> targeting only one subsystem.
> See also: Documentation/devicetree/bindings/submitting-patches.rst
>
Ack, thank you for the guidance. I’ll remove the DTS changes from this series
and submit them separately in a dedicated patch.

regards
Rakesh Kota
> 
> Best regards,
> Krzysztof
> 
> -- 
> Krzysztof Kozlowski <krzk@kernel.org>
