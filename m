Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196791;
	b=tvBus+YlpS2dkNDBXBJblRJY2m8EBYr2Gm47An3/YMj+m1370q0q+gvXljNBsoc1QB3Z
	 RKMivFF4TwXVx7TR0dgkvql44KQ8XSkmdcilb601N2SHuOoifAlC06N7XXrIxb9/5wYIp
	 BwaQpw/WtLiYB+ruuf3Gz7DMu436OMyj9QM34hruDhiTyTZb7XUktz71E/3F7loc2xXby
	 OT7tmw7iA7RHJcqElgIFKpsFniBKehlX+ThlF0OX+emBTEzOtCv7GAetMu4QtxeL8JlU0
	 mwkHe0Enn1bVNL+hBddgmstoG+lB/YnkbrPFjHfVzVAAAd3sQf+8pwnN/CWcVgG9+Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196791;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1N7og2GqKUhhSLYad5ARdQr94rAhDM1BnmnCiwBxHoU=;
	b=oQIZpR4Drjm81HYSZwtIP4G6uTKDnHtd+ENzQWHADANxrDnn4OhvUD1yRMyiN6iffR1y
	 YwT6XDDGDQnuaCUR9ZhCwBpCg2M20BPfA7xYB5Hr+4bbExAs9Xa31W4LD/2gSmMr5jml4
	 LJxPlvNY0ASgNMf8FLQ7BrOiGktuwrDFN+dl0dGf2k0HluKtwlTzqiA6Vt6q/x6vbUc4V
	 mSYya3GlOGAaGvHCclaQ3D/MKP2iG8/3F2FPSff/9G8l6O7bjVJ2nsSfu7PeGbCo/CZdF
	 1yvdHXURTxajXkgxmcL7THVgca1MFhik9+wYDew4s+yGWn1Mu1/tseYjW5UCxdmI0AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y1z7F1Uo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JhsCxv1+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A0E606A323
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 07:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1A0E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y1z7F1Uo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JhsCxv1+
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p6LU2382915
	for <linux-usb@vger.kernel.org>; Wed, 2 Dec 2026 07:33:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1N7og2GqKUhhSLYad5ARdQr94rAhDM1BnmnCiwBxHoU=; b=Y1z7F1UotElgwUVN
	CyvUyh2V7woK/4OXLokz5p/utYXY9FoqhZEe5cfBaNRb1HnFkwAGyT1OqZ24GKsp
	EqvU5XNRzExLA+qaH89AL5UROjv/VSDtn+I/nBOpM0GyiZota2TdVs2zm+sVDKE3
	g9yw1zpRZ+X84SOaFvVNKEqLHqJtZw/bXvtAme0sheMTzmB+ugdMkTKANyqRDUh5
	soiDSCqGlkP0xr5Cv95XOqm7RED2VTac45yhDGuTdkewHi9JEqL23S8ipoD8kCnh
	zx0L3IZyvgDsmH80ZTLFAx6jy+Bfm21jkV4jph/LbsIyu1UvSveUZf8QptW2ujwt
	gUEc1Q==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9j3k4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 02 Dec 2026 07:33:09 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0291cc0f2so163481445ad.2
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 23:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796196789; x=1796801589; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1N7og2GqKUhhSLYad5ARdQr94rAhDM1BnmnCiwBxHoU=;
        b=JhsCxv1+6+9A8PSXRzx4NfvK6FiHA2XdRYZmw+8HdiTcIoCE/B+eccnZgM8lA6v1JH
         eq1CF4YW5TrwLpTAe9YUjNzQWCgh5DoN1EmvY8+ePYw7189mGjq4IhLKw+H0VIAnG97Z
         geEX5UIt6dUsNIh7Rx0lNzVsXomKZoGjx2TbBlJF7hsQ6V08hTAvzK6VJxIFnjolA4LT
         BU+1WC9HzCDGCxo5k0ij2sEyabXtgi45tsiwZISjMD2MtdFi6Nb9zXEoqFa+P6xodxsC
         uFKSQeqOAEt+l2FhfjogHNY8WRL2PpszODAJqWYv3Pq4ed/z5QHKMWjjrlH2tVOOvlOt
         Xwzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196789; x=1796801589;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1N7og2GqKUhhSLYad5ARdQr94rAhDM1BnmnCiwBxHoU=;
        b=AecNmbDQFOlWqdN5Cfnhzp5J8ygOqMxAuusQRxB9jUd46enF0Q2rRoxKLyxfktcr1V
         VwvIg8JalbnZSOCQfdIMGSMfEQhwUXukc0wnjSwdFn++A6xojwVzlC1WzzFVbyJ/O11U
         FUOt2p99eupi7OWerPuU0bWAD7rgwbcdRYIWGaMrM5GOmav5vezxIduG6OInUdw/SByi
         pmlllEX6+h2FGCNYlDIqLtLM9jWPHDmC08uz/1XJt+vMP8gT6U8zBhyAqc9GhOaSH18N
         qPVY1VUJDrBIQl5PT12onRybcGDpdeRLpvcP4peGCZ68BVukZIu0nIJ1/RxYSt5oAv85
         u8og==
X-Forwarded-Encrypted: i=1; AL+hErGofJaqvn22tGOyglorv+ncDa9k8ReRQ/NkpXVLg07+xV0O4XRFPvJgDEv5rnrB59M1KJTXAFLdB4A=@vger.kernel.org
X-Gm-Message-State: APuU4Z+UDed76UrWvqfP7QbAwsk0ZS8Ze41IcTNfsjFr9xo6ogmJncC7
	3y5zTtVpqSRpifyGOmoEtGgN+WTioLkTaXywnHiCgwLN7l++IHq1r+J1TgHh9/0WRkWGW2xTSbg
	/E2b3HMuXHR47STMT9ajjlzdx4hrlA31taxeRjSwr+MvbXLPXuQmZGijqrMackGs=
X-Gm-Gg: AZFdTZewJb9SFCdlWZi8B8kVdM2UzkNhtzc4RPxuXda+8l7GMDC1KEsNVemqosmx2FV
	BuDESEqAFyOwl5ydwv3WhU9mOLqDjmeiLAVwtAOxgdW3pP81jb8LwK4yFnVThXS1ILitRyF6xGL
	cJusMRoJgYfh2JkpGldwFQklAPa8IB34IFqKq0z5aDthuSU8LSv+zQnV+MSDyTJbJfdfKMOMlbe
	8jtPmAsRyze97MSdSLJvneUFWaDnul2R0SDi+JuU2089xcKNBhgTDtrRr5TQwqwdM2Ao1+7e+ZC
	A40WGpN+FB2jOno6jCCgWLu0rxbXhVAuM5hTtMUg+wW+bXWSAdKa7jFhfcikyrIAQ4ZkVM8q4X6
	UsiNqtap29xRhptvBmuMwUDJFLwvswYIlilyH1z+xgovswkH7n73rK37iIWJKYoMCV1f41g8uYt
	w=
X-Received: by 2002:a17:902:f54c:b0:2f0:25ea:8fbe with SMTP id d9443c01a7336-2f03efb104cmr433009405ad.7.1796196789390;
        Tue, 01 Dec 2026 23:33:09 -0800 (PST)
X-Received: by 2002:a17:902:f54c:b0:2f0:25ea:8fbe with SMTP id d9443c01a7336-2f03efb104cmr433008965ad.7.1796196788720;
        Tue, 01 Dec 2026 23:33:08 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c42b1sm195064165ad.17.2026.12.01.23.33.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 23:33:08 -0800 (PST)
Message-ID: <2ee344d6-dd3a-4dbf-b0ed-3120e2b54a33@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:02:58 +0530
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
Subject: Re: [PATCH 4/8] clk: qcom: gcc-shikra: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org
References: <20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com>
 <20261127-usb-pcie-gdsc-suspend-v1-4-485a08ffdc6f@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261127-usb-pcie-gdsc-suspend-v1-4-485a08ffdc6f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0fc9b6 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX/r1krm1lWqOS
 wJGcXOPlqEUjfCfindaOXp82spIkQhJfTcxwqZRBH5VRPLyaMGiQ7rrSk5BcnolKMxueJqLBrWb
 v+qk2ggnW8FMG/Khc48/Rxr8R97HlQ4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX/jO8CwZGOEyP
 fmmOGJU8hvl20uR2I/dJOrAfQ52Rc0G/WO07Ik48WZkhFgsom6MNLcwk8Vw62EXM0sEHumE9nIe
 yWgEUO3fAkGvtEjeJOoDEcIuCh3yscx9mgBYUQIx5n2vPSfSNsYzGQ0mWeejt7Zb4qltt5IOfik
 suLVLkqC+zTK0i8ePb+TG99QFwq/WycEC9nRKAZiTplPr/13CBjg3dX3Ob2vMsF2im7FHAVpC9F
 sgATVKVIDdgBs8qb0JqVCo/Y2oKDZgauu9sdGpUHEQ7wm9jXD6M8BRjaf0r33MzSgBMmOvQTCLJ
 QUA0xCYV3Zewcg7aFB4LfeX2QCRryLtabAjMO+kuTFeFfnuC/IT3dBsw2eU8HWDRWSnLYHahTzq
 S0rCFukp5nzWQk2AjPMHI4Y/ILjUxkiWfMvKOqGLge6XpU8DTgZPux1Ost8fbFXmIvBocL1sxYJ
 ywP6zTqCA50r5MWz5HA==
X-Proofpoint-ORIG-GUID: X_s4Aj6QQAJumBs7FIOi-FXKw-DolTJP
X-Proofpoint-GUID: X_s4Aj6QQAJumBs7FIOi-FXKw-DolTJP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020029



On 11/27/2026 12:27 AM, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases.
> 
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/gcc-shikra.c | 3 +++
>  1 file changed, 3 insertions(+)

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>

-- 
Thanks,
Taniya Das

