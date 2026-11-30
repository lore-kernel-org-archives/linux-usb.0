Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060490;
	b=0D15Ax6OGHkMoI/whuc96Y4FsuLKlJ2CGTUND9dz0G+N18f9IojJcXvj3ZjS9SERqZ+p
	 tgh+n+w5UAcTAwJEeRaFxxA8qq76V75ThMq3LVgv3nbg1/qOPkdOCk9sbzXwu5WKuiCMt
	 dhTsAkdnLwz0GwjS7I2RtuoLG0pF8JR+ox6lEAEAE4/P1huPXdmVkzQF2hOBa4zDD0J3t
	 FgLifD+qGd/+Mldrk6nvoSYqN+xldvrHzgqnj2QAX+6lqL/mRcF9LLeR9SXyXDAAXAbse
	 Lmbo/v4IUeGnw1UJxWF+l7xcJQlLP7Amsx7s3Ham+TEL58lM5P1MtOq0yxH00jvMD1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060490;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AWbJxD+GBO188SOfRR0xzHeRVaARQN81yXQYs6gWDgA=;
	b=Q8yRqIST3I6qyiaTuPoMO9OE8B+w/DuqqhTRHvShoW/qnSTBjRit0a1Yc2tCBOoHOIN8
	 z22zFtH/LyUjIkVg/e8qmBZ1fv/aOjQOzvRUxXFKsczRnn+fFVWB3gBWSi8cApTH9NTRC
	 bHKeIhGqcxpxKmjJ4thP3rV/q+Z9FTGJ12HVbY6K0Cux3S29eLQfwoLAlMHaC7EHAhaBE
	 kAcMHbtv1lRqEw/Ejc6WoV5uVgtk0CM55iIihnZAnBkUBhW1oLX7G5oTZX50eX2rekgq7
	 l+DBDB8uOLdF6UIZNvY3Y3oDN/0B+hsH7sojnUFX/NK2W64cHvS6iM0xQidzZyHCP5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FaLSuDLt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cXYv6hJB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9219C606A325
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 17:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9219C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FaLSuDLt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cXYv6hJB
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjuAt2556643
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 17:41:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=AWbJxD+GBO188SOfRR0xzH
	eRVaARQN81yXQYs6gWDgA=; b=FaLSuDLtwUmCBkSskpmpd4ZpAah0wKJcqLyZma
	IgUo3owZyx0WuvVIDcTFXhj2yxCenVRoMyqCUaPAAw4W8oVd+QBNVs2dYq86zz27
	ZIHV9xqOdG/jLNh3W+Aphc9jGp3P3ULOeu7gSUdYFCg4XSfsr7Bh+18FqYMklzw5
	fBbtH93Rap0HJEJQ9d6LDPNVsVCmR4R+S53g7TT9a3dHyUTonfj6Phc5vXBkejor
	Yfn7+Zmu+pxXs6og/WY69diRjFR2s5GKPAGHHNs2iehzjQC13N02Y5E9zGfV8G79
	MS+yEpc00d58r4vFciE7An4/7/54yVlo0g/3jOgLNVgkpjkA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wftf7v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 17:41:28 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-384c78aa0dbso13261763eec.0
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 09:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796060488; x=1796665288; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AWbJxD+GBO188SOfRR0xzHeRVaARQN81yXQYs6gWDgA=;
        b=cXYv6hJBpn5tUwxpUbvKMdoC7Fzb9Sp5w1N2MqCABQFPsHD6DoS3HKMftBlmVdZAW/
         QrNTGpsAQ6nt1A6Th8gv60y9CBRfsprNQbkReyO5EJtCSssOCGec8u4VvfgNCKAKbtTE
         V6zsn0LZy/auWLIvGuppPpzaStJ1O7k7d6VT/tnhVgjXhCHJ8Cga1mHIfDmDwsNxOwOV
         ymJuETtkGR/GQ1X8k6wAj1NvGjnmmLJAJt0mFjWu3L11D6JGQB/OhxHDQoifNu4QRFwL
         b0RO2PfChc2aGMzHP2dSKgt/IShxQ5i93IEsHEbhgdTK6RabQbOxF0vymAtPApl6iYQ2
         SXgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060488; x=1796665288;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AWbJxD+GBO188SOfRR0xzHeRVaARQN81yXQYs6gWDgA=;
        b=Q0WwcIArhX57gCGH7cfVmWt5jl5uwzrlsc3nAhKYVt39FR3gra/Z6ZgfSpgfIv2DIe
         z3mnF+xs4uqghd/PGIGEKYXQrykOB6reZnCF1p4wGgMMtfzOTVkdoWkEqIl8nB5ai12j
         ttI1eCfLfCTRa44TOYyyCz6Si4d9R9GCt0v62eSf1XjqPAglmWu1qQKO2C1zK1vhLY6H
         2NZ9N1iQuFaxYO1rOV2pVvrmvVxp05HxRz29HFgu34esAvmhyYAeg9avAPB6pRvqaBSa
         XDfcbdH9pu7mnKX58r1xXVdpzyB/OQa5qNHBsiyQZlC3xN6WVcc25sKQq4LOF947iFYK
         goTQ==
X-Forwarded-Encrypted: i=1; AL+hErF/MLXYFAvf0WxGyRL9YPKHLDOqL8/tcXLqhrnBCjncRif43LcfvhPW5T+oecavNUGLEoIqiVN/jSc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xpr9J+mAb4+dr4EaXo5HC38Qbvg0hyDNX6wSgJ5hNRrR3sWF2
	yDMSVjFgoo57zBntbiifR0tSoECB+7pU7CH1+XhMK5S1V5lmESL9qGLg3rgYRLnnpc8zopabqR7
	/ajDELXWcziGLWzX+cjxkGoUrJUym0oQitiqLcnkW9c07PPOVgZpeqvVjSh9iGgM=
X-Gm-Gg: AZFdTZfEB1SNzmcm4efm5ZE+XDsB7pDJi840jvW1+3USfLHwyky6zpkjuuoJmO2DoIh
	/6bnBFESlu8lYduD52tJCDuW0gzbGnL0k7Js6zCkhiPRuaWHl0G62ZbL+H7m2br/AdyOGKR7qJm
	R1A2gafP5EOd1aARMQddu01wppJuACsrv/+XXeT/2HxLaLhi9t+KWggMFiecwO8qeoszuGFNeT1
	iGUlOeq2agexWXgT4lP3P/ScJax0FOxgUFh2zU7/7/GF3mklyrvjqFE8gN2oYmW85iZVyOZPzQ7
	34j3gMr1JyRJ/UsejP3WJfdHUIEQbVpofLHkEQekpJI3afRvMz44+aWDuvE/naq1AY+fqBmURRf
	gEwQ9VVGAroN8r8ersAHmHgX9IRrrfb/C+qicwSUQAKDhwlDDw/mxsuwIzou9RxgcVM60aWvSdz
	JfO/8Rlc6AIDpkA6g+LV2v6IWTzV838AdJ8c3VFFnHoTc=
X-Received: by 2002:a05:7300:dd46:b0:385:7762:e1a3 with SMTP id 5a478bee46e88-3857762e729mr31943220eec.24.1796060487971;
        Mon, 30 Nov 2026 09:41:27 -0800 (PST)
X-Received: by 2002:a05:7300:dd46:b0:385:7762:e1a3 with SMTP id 5a478bee46e88-3857762e729mr31943198eec.24.1796060487456;
        Mon, 30 Nov 2026 09:41:27 -0800 (PST)
Received: from hu-kriskura-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm124156668eec.10.2026.11.30.09.41.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:41:27 -0800 (PST)
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Subject: [PATCH RFC 0/2] Support dynamic icc voting based on negotiated usb
 speed
Date: Mon, 30 Nov 2026 23:11:11 +0530
Message-Id: <20261130-dynamic-icc-voting-v1-0-1a05a5320adc@oss.qualcomm.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADi1DWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyMz3ZTKvMTczGTdzORk3bL8ksy8dF0zC0sLQ1Mzy7RkEwMloMaCotS
 0zAqwodFKQW7OSrEQweLSpKzU5BKQcUq1tQCCexKDewAAAA==
X-Change-ID: 20261126-dynamic-icc-voting-68981569fc40
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Pratham Pratap <pratham.pratap@oss.qualcomm.com>,
        Jack Pham <jack.pham@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Peter Chen <peter.chen@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060483; l=1608;
 i=krishna.kurapati@oss.qualcomm.com; s=20260707; h=from:subject:message-id;
 bh=Nn/q6QuPTTLaR0NF389gqIFP47hE2T2pBUZLGlFsEZg=;
 b=zgybhS8ZsBbh+RPVKauqotbTmPkIc5Vj1KTIKwITIJpcGHqCFg9GuaH3tA7Okp9DoLsWzO2ub
 kI37IogbippDk93U9Sq7vEdRs/fumUKj+n+e9RaGCEYTTKRgJ2SbWQQ
X-Developer-Key: i=krishna.kurapati@oss.qualcomm.com; a=ed25519;
 pk=6PmiuwGCdov3wRO+bdmRlRxRtmJyDKz3ED57LLPVgds=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX/eo1J/xXm5cL
 1VVQh2n+DNPTXH9LS/0W1mscQumCF2yLmedX1vM8yM+I2M8fSestWuM/JEvftyZ7PRNIYG52JC1
 jmXyK78tp/N6lhuOaHEQRdQoZPkhv38=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0db548 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=VcIqz7rIA9SKr9RYLWcA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: Zwyr7vCLBBZEFq6TWu6HkVuw-0EkkiHw
X-Proofpoint-GUID: Zwyr7vCLBBZEFq6TWu6HkVuw-0EkkiHw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfXxIp1ST0sKWtm
 V8DijHfUW0yVGasMYqih4hiS507HUQJMVEoPNI/JIbzODjkQ57kKEZH+K1WkR/4K2lsW//S+gZ+
 3m2UaZJmOYmfpqDRc4grR+hXXY1q9BxtUue0j5DdmHoCGbFKSqQGFfBj/ube8m3Jtjg72nyRO/S
 HBjWB/EzxbJozXXli4YGFhgVlVqOULnQGaAstdLmAMaTuZNem6wgf/b7nsg+JyoaOBRhW3kDWQv
 +JIRrN4DLHLtCpuVRQ1sd26vuJZN3dP5sF/3RMxWrCgRpzxufo/Vkex+WXRwuj8UVKI295y0jXm
 cRczrE7Fi1ZsAGavS35Af/cgdKVQnwQtZhJv9d3ajVYsRJaHaEqeQhYKlkPZW7Uzg/9/83D1QrD
 2Gpk6Phjfk6Z2b61pS8wusTdcALl0jMYo6sNoIxc78fGPdDzwcvbmhEXngLPGyR8lp33RzGT/bB
 3vylwwavhgrvrGovQsA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300070

This series allows DDR ICC BW voting to be done based on negotiated
usb speed when host mode enuemration is happening. This has been done
on downstream production builds for a long time to conserve power when
in host mode and high icc voting is not necessary.

The implementation also is a pre-requisite for a multiple other follow-up
patches if the approach gets accepted:

a) Core clock rate is currently static at 200/240 MHz. This can be brought
down to 60MHZ (or whatever hs clock rate requirement is) based on the host
notifier implemented.

b) According to [1], the qmp phy drivers need to know whether the device
connected in host mode is a SS capable one or not to enable autonomous
mode accoordingly. The plan is to remove unused speed suffixed phy mode
enums [2] and ues phy_configure to inform the phy of the negotiated speed.

[1]: https://lore.kernel.org/all/20261106082716.128968-1-tapas.rana@oss.qualcomm.com/
[2]: https://lore.kernel.org/all/3de365a0-4632-42ea-8a8a-5a4765945a76@oss.qualcomm.com/

Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
Krishna Kurapati (2):
      usb: dwc3: qcom: Refactor DDR ICC bandwidth setting into helper
      usb: dwc3: qcom: Vote ICC DDR bandwidth based on connected device speed

 drivers/usb/dwc3/dwc3-qcom.c | 118 +++++++++++++++++++++++++++++++++++++++----
 1 file changed, 107 insertions(+), 11 deletions(-)
---
base-commit: 90d6263e867be7089b3d3323bef8d2accd327c77
change-id: 20261126-dynamic-icc-voting-68981569fc40

Best regards,
--  
Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

