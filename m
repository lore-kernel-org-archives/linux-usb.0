Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196676;
	b=2ExQsQlWpj/e4EKteIMfETWI81YH436yHPSZkPEhfwsUdlhQ3h9PUhm/jxkD8pX5nq6I
	 BeGN18HfFXDthAZgNQxYi+QbYv8ZvIlcn6eExP1DaZE2fRfGI3c1Pp6uZsRjBtGWjDGfk
	 PvVogmXg1LP8sVLqoM4nxr5ICg6Hv+/vU09m1jxZQFwX534/cNc+qSi3M03EcCAKnprJA
	 tYIhDk4xfqZCj8GWGSoDMjBK39ZPx8XM40aehCg1oyymbF/ZKvO57ExJV3y0uIN4PsSuU
	 eo5oOSSlGkg9cZwEQ3swsYGV2vfHtDk2UBwbmnU5+v4b3uPmUfrAmlvk2z4L9dBKdvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196676;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3yfZl+VyC4K0TJmEi3IqsD4l+hjq3Rxg+fvJ9sVp6io=;
	b=DW7GxBwhBgXjoq4zfi0U+H+dcW8Vb/q0i+yejwoYqH/IKlcHohTYo9i0qD2o3ZnVcHk0
	 w+bk0nVTrsaEGtLeQT6SyeHjr8HMchiATrtW/G8hADcPQS13M/wpsovH4yWaBXlKUor21
	 dLexpZ8zq/r1wvpa7EazkzKibPp8mKkKwAjjGDQ9N0TIIOB70oep5pehnSp//5TTq4A5y
	 MMgwS7vTGrV1OBjIMFHodf8d7gbrf54R78G/iZ59h8dDE/Rc41C5hdftoI1syNgSbC9FZ
	 6IT+Gy16+Vt4sK+4lwt+2CIXh4Q8NWDQDNhBQysrRsye6rYnvIGcoPWgNdBUDrqcSXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RzFnsW95;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ls1D5kxD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E1D606A31A
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 07:31:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7E1D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RzFnsW95;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ls1D5kxD
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p7iH2382959
	for <linux-usb@vger.kernel.org>; Wed, 2 Dec 2026 07:31:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3yfZl+VyC4K0TJmEi3IqsD4l+hjq3Rxg+fvJ9sVp6io=; b=RzFnsW95R0Q9yZ42
	T2clCEKOfH/X0o7rDe/wrwn4IX6f5YC0m4kahn5Bf4nUd7S+pvu3yILYCdYgOjh8
	CFhB85gGmsdpxgQ09V6+Nl/Pzo8kxgd3wWmJsCqODd/CUM7vmQqezw+o+zvfHJ5D
	BY0m3/PeML//tASfNGKiHjdBHgwEewsY3U7OTpUhoG3aQ22b3M/YYQqp5t2CbYRJ
	YR27VJa9zxpVpr49Y+K9r33EFBr8BWgfyiTc+TmpMLL4JSpktRN6C1fWdTgzper8
	8aeJ+5ba5cNp3AFm6X7T2zrkmoVCvN/8B3AR4hq09wqecGAguhuWron+oeV8bGhT
	KMcIdQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9j3a1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 02 Dec 2026 07:31:14 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0381f07a0so132099745ad.1
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 23:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796196674; x=1796801474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3yfZl+VyC4K0TJmEi3IqsD4l+hjq3Rxg+fvJ9sVp6io=;
        b=Ls1D5kxDUH6t/A9GQk+IWO28DqkAcVrpnsTN/62eIfsBNocT+CJlpcFMl77G8/sKOV
         bT3urM8zLVz3lu/B1Sh9bzfHxs3PfjBybTEzjg23/icW11+rt6bapAvutA4ESST9SeSv
         83/kwLS5H464KoD8xEtGlb3ef32qgUAFf7lvBQcHOLngoGxeW6VjTg2d23DcHDxpHeZz
         PbVApcXE6S7PAYDaBxZMNAlUUfrEj31ebQ1DG/yQQ9+IYgrwSBj0y/7aqvGuxHp6s2LJ
         1epg39JS7GYn1nMctX3hShbN6fA6/Ljh+lo11jAW34FZCX5FNcMC+WNdEKV1L8o4/ebF
         JesA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196674; x=1796801474;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3yfZl+VyC4K0TJmEi3IqsD4l+hjq3Rxg+fvJ9sVp6io=;
        b=CM2OPm5XXEsVYIdmUmUPpjLxy9sAGjGoPHdGC6v9xhbKaqA+Neye+bRYn+zTsdczri
         gDiqzKTvAxCDyI39/xff9xk4VavdaYztnsYA4fqvuau4grPXhaH/6Ms9OQ8BfUQqkz0Z
         oOrC/v3cSkesH1XyYasG9gKauo6nOWlbQ7pj6WGs/of05MU2vGHAyQ/F7JOKU4qF/8aY
         4yGFaLJKfLg+Y3a/mI0UvU2fBA95ONQuW4Yr9f2T5GVf1aBzITWzIEE75YcYQF+DXGjs
         s0cp0Yhen1zYHhD2XlLznjP5CRtDtP2BDUif+DQpUlCZqaqAX3kj2ibQ2NUQTtLyajKu
         TG0g==
X-Forwarded-Encrypted: i=1; AL+hErEM4mDlyKXVLod1l9NOVZQSPneLsYS0dG93fIUv5tjC9n2vkfU5ABPojYc33249NVsod2qKmNKLfc4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8D0r87j009+SZ73vDXgDwHFGwRjuZzctpWoaP6sDTzExXpp8Zg
	Uii+rAaTSX6QoW+IEPr/pctboTlxfLHKZyIPtqmQ06AZMYkmJOQKqmXfDCEfZaQrpxkfqnzZed2
	+30xequPc/6BvJNoYzLe4ZZPp1t3ppurV0AWzhCrPzUQu54EnRGTiI7Mc0u3BXvw=
X-Gm-Gg: AZFdTZef57t6n14CnWSf+F+H/aHNsM/23RGr9/lLIT9V/gSYzZq8QhCNjx4I8BZLzWz
	tOz3mOIKmBtvDTRchzcD8qw1fZHM6hLmi5HJ/xNKygVJMWBnWbEhzLcxEBQ7CVq40HgH8dtN4Le
	zXi47Eq3OHu171h3zd57gORZr6IiOuglnl8bf8cI4lxtTDoIB28KeGRh2LAwsflej7KfWpRJCld
	wpAIIZYOzHPCiOc2NGggPtXAw11hqYyMaBrRMO/Vh9kp2Rqss3U04iQEkeV/kZFA1AtxabQckrI
	J4LC2GXogex0QXUNkUgx70zCq1bBIf07CaiPUZDmKsvkC5sLNQrBEAhLfCpgVptu6FWeoLs5Qht
	XY/5O+9u6G5u2JNEKSxEfB8Nuc5I/nF6mQodwmXHeQfO1jVhMrpepjNSHr5tn/FmDplfKnwCEJg
	==
X-Received: by 2002:a17:902:d2c7:b0:2f1:6bf0:af1f with SMTP id d9443c01a7336-2f16bf0b11emr34595525ad.12.1796196674347;
        Tue, 01 Dec 2026 23:31:14 -0800 (PST)
X-Received: by 2002:a17:902:d2c7:b0:2f1:6bf0:af1f with SMTP id d9443c01a7336-2f16bf0b11emr34595215ad.12.1796196673889;
        Tue, 01 Dec 2026 23:31:13 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0c1430b9bsm139476345ad.0.2026.12.01.23.31.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 23:31:13 -0800 (PST)
Message-ID: <c5c97731-4ee4-4f54-bb99-8fcf055ed30e@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:01:05 +0530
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
Subject: Re: [PATCH 2/8] clk: qcom: gcc-glymur: Register set_hwmode_dev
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
 <20261127-usb-pcie-gdsc-suspend-v1-2-485a08ffdc6f@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261127-usb-pcie-gdsc-suspend-v1-2-485a08ffdc6f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0fc943 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfXyKEnxYFtIcBu
 5DzsWpVywxEo6GcORP3W21uiMfp7pNkzH8KEPnztrUlkwzCVusgmIXmka/hpwOyLKQGbwTD6BoT
 WFlZnmuFVka45cjesPVLGruj59Jxwl0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX5a4JjopmZ4CN
 8kF6O0YoXoeJ0VPPJDclSrHMnU0SMfJtxrRxhcPGJwPqg7jrsUm4hlrNdMM8vqdJ7Q+zFPDmtvx
 pKJvXCcKyLWGdOQi8hCPKn6kkWjlhYMNiZP72UyW13YNOxMbfr29FtfTT689z8nWFmjMDRNfAPQ
 2PbAg4tzwe7J9NLHynqRI74PoaX++z/KQxehxQzE1c3eiPrbxJHp7bCBEvltjfEWOV+VziE7wwJ
 QlCWvJt+HJ1CgNVUkae9S2v2o8XtmaAsJb9lJRzBv0QwU5tpbh/mgK0oWGPkTEKOpdz4EapN3ej
 5Nt3mVPCwbXv0oFF1dJSRbYkuz4MnrqevH8Nj9dqB8X6kTutw+B00X+uBjrpcuneqtPW0VBRCto
 A9dK5uW7Kq02R3wj84GA+62hByILAyXnxL8CdrDTEQPC53hQ8czkTtWrrhK+IHENdcYoIiUvgQA
 +L5dCq1v8bzjyFq2icg==
X-Proofpoint-ORIG-GUID: q4ytfth_QmXoedxv82IcRAK6GtifZwif
X-Proofpoint-GUID: q4ytfth_QmXoedxv82IcRAK6GtifZwif
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1011
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020029



On 11/27/2026 12:27 AM, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases. Also drop
> the PWRSTS_RET_ON flag for USB GDSC's.
> 
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/gcc-glymur.c | 46 +++++++++++++++++++++++++++++++++----------
>  1 file changed, 36 insertions(+), 10 deletions(-)

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>

-- 
Thanks,
Taniya Das

