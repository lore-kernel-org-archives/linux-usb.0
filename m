Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619499;
	b=fH7VTgtDDKev1nFE+lLracZ3+l4I8UaShqThNO3Sd4scIwqGqgPd23u1Oi1NRgMJHM1U
	 nYxUXsqbrWqAje+clMtKRj8ZkEe6PWErxyMOnxrRFsLaL/HlSioTVkqYzf0CSFT9dHg2G
	 P3CMt/id7jzw810ihO3dPjNKdUm0UIVYY9r8DLl5pUXhsZJyEi0iKZrQYNv9YfQT4c3uq
	 mhRURn0tkTEYnE2jQs+RBFF+C3lDqWmqvEs/hMVEYvTWuDRF4Dq23tRfu281/TTC2cEZf
	 SQmNu5/2Ws61FzjWykgW6Un2IZhpwbhEIWzLlERs5wXYBrRWbKLTyNWHEelvYUChXYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619499;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=13o0JRdIE9CeL0sRIESSIshPf03tzJITsL/YC1mudfc=;
	b=dc8tGx8hVhSOT53ZhwLV8SODvzqvVtZvr18avKRUMtk9Tj58sUYFo+nJc7H443cwq+Q+
	 tXrA6x7oiF43p59CUxzyD87U1YN6K65rE1cRm+Zf7dwR2y2zYdZH/DyeDMiyV2KHf12Xy
	 zw5C50mIszaGiBkHoL7htNBO+nNBltvqEQfFS3kM3l0TkvCYpmM8k5NypouP+WjC7TLmi
	 eV+ahQkAX45CmanPyuQX/KigbHkzq+Patw+jAAejJVvIMi0T1R/A7LV7A9BPBpHuAiHne
	 YXRgIuO5xi+TJbX4kJKM19ZQcKAkOOyqp3glKEBAZdubF6QgL4WNob0+F0aU2bi57aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CO9/l1Ls";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12144606A32F
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 18:44:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CO9/l1Ls
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0BD01F000DA;
	Fri, 18 Dec 2026 18:44:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619498;
	bh=13o0JRdIE9CeL0sRIESSIshPf03tzJITsL/YC1mudfc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CO9/l1LsqCg7z5UsaxYnbcxg8dflHGugj6CU6pVAsYshovI40sgQjLhlpCyii5Van
	 jCIxYkmzdQAtwzmrF5e34RAoSVTAf8Eour/C73NBkKScF7ThP1C1gWOt6lpvcwWoCW
	 uZWgsHxwDpBgDhDL49KJmpADnd2KGU/JAf38IsgIwksIWAa9u8gaeRA1jRBeFPyoCq
	 j9qYPhBpT8yRumcmitjF9nkZR4fiePNJYuyygGjfB6PoQ68ziah3okvJgTsSi9dvbR
	 iAVZWoVPFI5PWyt9eii3ygEPUMD9edupiDsn5kY4Oc36ie4jyDn7gnBj24rs1XpdXG
	 3z2zbJlgJaAoQ==
Message-ID: <sashiko-outbox-278437@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/5] usb: dwc2: gadget: descriptor DMA fixes for BNA
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vadim Yuzifovich" <vadim@yuzi.co>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218182422.49650-1-vadim@yuzi.co>
References: <20261218182422.49650-1-vadim@yuzi.co>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:44:58 +0000

Sashiko has finished reviewing this 5-patch series:

- Patch 2: no issues found.
- Patch 1 ("usb: dwc2: gadget: write isochronous descriptor stat..."): 1
  potential issue (1 Low)
- Patch 3 ("usb: dwc2: gadget: mark completed isoc OUT descripto..."): 1
  potential issue (1 Low)
- Patch 4 ("usb: dwc2: gadget: restart descriptor DMA isoc OUT e..."): 9
  potential issues (2 High, 6 Medium, 1 Low)
- Patch 5 ("usb: dwc2: gadget: drain a disabled isoc OUT endpoin..."): 5
  potential issues (1 High, 3 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1 and
3-5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218182422.4965=
0-1-vadim@yuzi.co
