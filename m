Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796124104;
	b=GCw7m0Ul4/BFY/PZmcXjDcxgrcMMz9RBN4/w3rw//8qeImKhg+JxCzg9Tl3MpwtjJwgQ
	 QjW/P5E5wlnMaIZnQZbX7WzekZlZ5HVXP2anMxQpuFBhadLqMyHPPw+OfznRYGm+8lkV1
	 DVj3NyKEzMtx2gzenyrGlTlF96k8DKucQY1iC5ObjwKen50Q/MBwJdGTMPTAy+JPxSOcu
	 CRREDbfBqIfhWdj6gO+emwV1q1A06zWsFq8dMTHH4YjWxAPnOnQJ6yv0s7sAWV2OEkvFD
	 A6R2mH2bBTz+0tO8+dvLYv2Vx/wS9nBPfM2CKmSIev8vE6NhCE8zJkAcx/yv1EO2Afw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124104;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gpt9EBhX6VaFq4ZZzPtSKYBW+92/C6J/9xTn5HJmSIE=;
	b=pQNxGY+HZitWJk1q8l+Nccc5Ia8CMxDM0M7lpwKWd2Kwsufc0jQz3p+zyXL1TcXGEFWN
	 /nGbwdQ+iBgI+Q1OzsBuLrWUuFew+I0fvQDUjmJVXk+ycMgQQXMMOVj9MeuQJ07zh4oBr
	 +70fOcdgw/gpYZVFsX3wHO4v+2Kie1ps2+xfVI+0o0GwmsnFh+OxE9DqMrpqGS+fZxfhJ
	 9S8SpKZS1yc6SwKZhU5SItxp0xc1fj3FDmf9CPJBs50e5BjflSXdXNO31+3hvTzD1wyBB
	 hs5X/PkpS4P4WjEXPvT6mOnpEcU/iv2JJY4goCjE/M0y/rs9jrKbLmZUmy4rUHEqE5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PpiVjA9y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="I/nuFjoi";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7259606A320
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 11:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7259606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PpiVjA9y;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I/nuFjoi
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQH3P827536
	for <linux-usb@vger.kernel.org>; Tue, 1 Dec 2026 11:21:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gpt9EBhX6VaFq4ZZzPtSKYBW+92/C6J/9xTn5HJmSIE=; b=PpiVjA9yxPkUG7/T
	WqWwSJ2vS5JorQVIKUHGFJDiotcN6Nx5BMLbu9Jti+aeuiaoifSDQazzioMSN+ST
	9FM59jnNmo/iqO/ozemg6oYoNkQdQxX1rLHCD3+57iYKlzwoKAKvMJ+LlstgjOMf
	UknTJi1zobR6p/neDnkB3QcRTD/aD9ExvBqW6QnHmhmlU7s4b7hH2E5HiEHOpzKq
	kAduyPrRO0q0gW9LVQhgkMifG07fkWoAGYkA+ussx1Opdkh/LGdpsYtQkEkUIS1F
	TtYFbonXopoipWzXff1SRAmGiLrDAMhLNL9CTyY38Mblg/4sFYYc37YWqI6A5U8v
	65vAkw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts1r9q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 11:21:42 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b7614e9762so8354902b3a.2
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 03:21:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796124102; cv=none;
        d=google.com; s=arc-20260327;
        b=aU6HC1zg8hUWZgIYxQS2qnzCdp76Rbx2+aRaqkf3Rlibx5Am+na8B1XY7wT2d9y61V
         wXuDFNq2py5N1ubti5DLcUy9+l60Dc64SKvEikycUS1ag1VS8w9KH4pXH1uFa+2RPxK5
         NusLstIuIFi6T/JC59JO2eh1wb6l6H0Xp3jxHIJCNAh07/z9lDWHgDPaF01eSYJnT4Kc
         /ER2gSHRCG8fheA66FqT2cmxyQwk+C5fdapET3JaR+iDTFVHYba9jl4yy5Bhacutl4AR
         p7CSw57fFDTH5YfqoR2YdoVM3/fWAkTEm6gZEvqOKiEwwSdRkwyXw9RFNKHRi05+M8S4
         AuoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gpt9EBhX6VaFq4ZZzPtSKYBW+92/C6J/9xTn5HJmSIE=;
        fh=WlGKRo85oRChed/PES6kaH5R+U/ORWwN6U2t/HN/OT0=;
        b=QTsVCBGaEWRGIg4YHvFt/3DlITSDKfOB3UUOVwCNzAR9FoVZWLbdnn7pipiXTaDLGF
         Xd/vyi0Ns0uP5x2JmldmfCGXyPD2DQu+zlUfTycf5hCSHY1sSdW6zscZKxSF4GL7jeYT
         PYg/vmGytpJqlWIs+cS7nbfIF5bbWlInlm9d3hmx6qIlgchvm6YaJJ5ZAxq6A/L5kqa/
         YKJ2Nk3pgRc9tWquF7K7mY60IILT0E2qH9eDlTnI1lAK++8aCrTnusV6PhNZnt7MgS1U
         qC5JOXonICNMhI8AbkH0Ze9tcGCE72q4tk9vmlfPrqxi2L4RtyZWiAPuPEA8vqS7+nFw
         H5TQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796124102; x=1796728902; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gpt9EBhX6VaFq4ZZzPtSKYBW+92/C6J/9xTn5HJmSIE=;
        b=I/nuFjoixOThRP6RRr5w/eBHLuOC1Ysnx94pDq4J4WhJoWr4dX0Gv2o90n5IBNxIo9
         Fahix8gj+M0In6TzdQj+VR7aGzQuVgrwvIC+JQpmt0gvo7nE7mKO0OpffQ0DAsEPVT9u
         nHyFYvXO7SiK3S43i6nk6IgTYZQdCanvIOU5mxJZF2EQkVtk28qXoyJELKKpzWDVezAU
         wwNY2ZITwIUEr1kEktfgBJExTKaDwaAzhZhj0lKC72yOhgDo2qcJpNUI5PVjAzM5ptIp
         A9BWzoaS8jS+rsTY9FSJI6A3whn1nTrG3c6Bj9kiK17ZyBjK1Ojfjb21/cCC6A7dgUl8
         tlug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124102; x=1796728902;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gpt9EBhX6VaFq4ZZzPtSKYBW+92/C6J/9xTn5HJmSIE=;
        b=nm+gjSN0yL7ZW0JbUQ1Iqug+rHeoobgregAlw9Tw3bNL6Fi6KYy0csib3FdGHnyi3W
         I3cTlf3MrPMgQhds7XJ5WkE7xS6/NLKRuUE2j06WA9dufeGWXg1/uZUhYU0OL33+Z7b5
         rC5/Yal59Ot261hwt6KqSszXH3q/hZJu1o4zOxpihdI/tQE/4jTqJtozDFAZ8sC+R45K
         6tPF0i8tXhLhQbypaDtuwsCgkDT1XfsxaP6ufn6ESoDwuenpl5nIMM279Fi2w0hmOOlR
         nMl1sL4sglxTcO/fXeRBvpqYYC4fXFcr+3is6yA3V8eLojlMFlORnsCIFX1z/3qPEIxW
         fQuQ==
X-Forwarded-Encrypted: i=1; AL+hErGJL4tGuiC4ACxMRjeAlVptJqnK0O5cc7WM0jHOQ9PkiL7fuWcc8swk6Wj80gM9kA7zo/nKyIr6Cr0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9o9Xa2gHvErgDs7SU9q8o7szcMYj0UMSyBwTzEkIhY7oxGp7Kd
	yapfXjLn9qXQ5tdwxSxipvO8Aw/zSyvBIfl+AnbLbOde+RuK95Ljg7EKn3L72yZLYg1C3IwEaZl
	3cbHwVaQR6/rN82YArNZGrPzuZCE4crNw3+R6pjDxEPZIkp+Iw+PTdbbQ+a3fFxc74BcmnfPm5u
	X4puJ6YWPGtAp/NrM/iISx3Ew82a2G6x49wPpZIw==
X-Gm-Gg: AZFdTZey4YQ6bEsdI6fOvbGQUJTtX3kLpZ4fzNYl9Hek6GL0hA4n+WGR/mtXWp8gTaK
	j70tTDBsdQ1oZKU5QZ1So2rr7JxjzmE7PYnNlBWVcQ88VrOsjqdQ33QLIvS9fX3soLIwU07fTIa
	uI0aIdm5AtMlVeSfH9R6IX/OHEY6mwIdtnxSq3IfM4Vy5M0oJQ8mX7L6onwg==
X-Received: by 2002:a05:6a00:14c9:b0:8b6:2ff7:ab9c with SMTP id d2e1a72fcca58-8c87c09e818mr32375231b3a.27.1796124102127;
        Tue, 01 Dec 2026 03:21:42 -0800 (PST)
X-Received: by 2002:a05:6a00:14c9:b0:8b6:2ff7:ab9c with SMTP id
 d2e1a72fcca58-8c87c09e818mr32375196b3a.27.1796124101591; Tue, 01 Dec 2026
 03:21:41 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com>
In-Reply-To: <20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:21:29 +0100
X-Gm-Features: Aa3M54obKiCHXX9ipsvzmxLeD2ab41juJaiUlS0azHKK4-sIOz4o3nulxhqxAj0
Message-ID: <CAPx+jO8zmqEo+VN33zk4+sAMLU6Wd8k+mUX32RDsihbEQ_d0Yw@mail.gmail.com>
Subject: Re: [PATCH 0/8] clk: qcom: gdsc: Allow USB and PCIe GDSCs to stay
 enabled across suspend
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
        Prashanth K <prashanth.k@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NSBTYWx0ZWRfX7U+s1TOVWxSL
 /gqe8i1WyihDPot2lzo9MR1fu0GBrymJOlBb5511QTNhVI0uIR/xWKd2rMqtp/DHOt5QjRn/oxc
 KBdSkqCLXgqehpCiscjUaBT1sUtnUgdh6KHhDwIGYfuZWWYgteVKyHq5VrgmQpFWumYLZR6A1kn
 cpyYz6AcFv3oyHu/gBZZR5QQSlfLmXlr2eqqm2XP2DJvXGq1N+4wzgL8z5Erg/2Ij3QkVEfiUL4
 6fvYcqbZhJnsg4D0A1X5+/8Bi8nZmufRSxea2QqPQQSMqtxO8yxxJuTy2Skc3+a0yVvrF//cHgV
 en6Fb80v2nOe5SCFiSXgyaZf7yzwQZX+slBYgbqR+h+Mt2+ne5QS7zKg0Eqh+pV/6HfD6bt6AAe
 IUOqcAnAjwBibP/jIs922V/EloorrKqBU71hFyt6afZYpqCM3fsQj+jCVg9lss4m0h9olp44zfF
 F6G0gd00KAYgYTIeRsQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NSBTYWx0ZWRfX23xVDUWiuWfF
 8e8eV/Y1qh1SJUrP/rs7q48DOZyyk5vaqE+4IWieAZkeWbiUVDUvv/BDtCulOSZxboZfl7hlS1x
 BjiZ44Hn+gAZ4mVowKJYOolCU3j2+Tc=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0eadc6 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=yxY-ol-KuWQ-sZKbbu8A:9 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: EtIpsPSZiqRkQDPUzTn1BrEjvyXNrm4x
X-Proofpoint-GUID: EtIpsPSZiqRkQDPUzTn1BrEjvyXNrm4x
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010045

On Thu, Nov 26, 2026 at 7:59=E2=80=AFPM Jagadeesh Kona
<jagadeesh.kona@oss.qualcomm.com> wrote:
>
> USB and PCIe GDSCs on some Qualcomm platforms need to remain enabled
> across system suspend for certain use cases, such as USB host mode and
> PCIe non-D3cold. These GDSCs currently use PWRSTS_RET_ON, which keeps
> them enabled after their first enable even when consumers no longer
> require them.
>
> These GDSCs have a HW mechanism to stay enabled during suspend while
> allowing the parent voltage rails to turn off, with HW handling the
> parent transition to active voltage rails. Use the existing GenPD
> hwmode interface to let consumers request this behavior only when
> required, and clear it once no longer needed, allowing the GDSC to be
> powered off when unused.
>
> This series adds the set_hwmode_dev callback for USB and PCIe GDSCs on
> Qualcomm Glymur, QCS615 and Shikra platforms, and updates the correspondi=
ng
> USB and PCIe consumer drivers to use dev_pm_genpd_set_hwmode() to control
> the GDSC dynamically.
>
> The clock and USB driver patches need to be picked together on Glymur
> to avoid functional issues, since the existing RET_ON flag is removed
> in this series. This approach can be extended to more targets in the
> future.
>
> This series is based on top of below qmp phy suspend/resume series and
> depends on it:
> https://lore.kernel.org/all/20261113103111.156476-1-prashanth.k@oss.qualc=
omm.com/
>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
> Jagadeesh Kona (4):
>       clk: qcom: gdsc: Use GenPD hwmode to keep GDSC enabled across suspe=
nd
>       clk: qcom: gcc-glymur: Register set_hwmode_dev callback for USB, PC=
Ie GDSCs
>       clk: qcom: gcc-qcs615: Register set_hwmode_dev callback for USB, PC=
Ie GDSCs
>       clk: qcom: gcc-shikra: Register set_hwmode_dev callback for USB, PC=
Ie GDSCs
>
> Krishna Chaitanya Chundru (1):
>       PCI: qcom: Keep GDSC enabled during non-D3cold suspend
>
> Krishna Kurapati (1):
>       usb: dwc3: qcom: Add support to keep GDSC On during host mode bus s=
uspend
>
> Prashanth K (2):
>       phy: qcom: combo: Keep the PHY GDSC ON during host bus suspend
>       phy: qcom: usb: Keep the PHY GDSC ON during host bus suspend
>
>  drivers/clk/qcom/gcc-glymur.c             | 46 ++++++++++++++++++++++++-=
------
>  drivers/clk/qcom/gcc-qcs615.c             |  3 ++
>  drivers/clk/qcom/gcc-shikra.c             |  3 ++
>  drivers/clk/qcom/gdsc.c                   | 21 ++++++++++++++
>  drivers/clk/qcom/gdsc.h                   |  2 ++
>  drivers/pci/controller/dwc/pcie-qcom.c    |  6 ++++
>  drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 14 ++++++++++
>  drivers/phy/qualcomm/phy-qcom-qmp-usb.c   | 15 ++++++++++
>  drivers/usb/dwc3/dwc3-qcom.c              |  4 +++
>  9 files changed, 104 insertions(+), 10 deletions(-)
> ---
> base-commit: 47588e4c16d8876d3058bcec030ed8a016794b9e
> change-id: 20261126-usb-pcie-gdsc-suspend-7a99c6b62406
> prerequisite-message-id: 20261113103111.156476-1-prashanth.k@oss.qualcomm=
.com
> prerequisite-patch-id: d39d8cf075595b668e85fbc6c3cf7234c318602e
> prerequisite-patch-id: 5f7421fa9312a84661ff4a87e946f315e8dc27e8
>
> Best regards,
> --
> Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
>

For the series, feel free to add:

Reviewed-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe
