Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361608;
	b=IjrTHXNVOCv57Dy00LLcNoMf8zZ5ncIjh6RBtoMEep4Cc7tVYjGBUWlMiKW0nhnH4zsA
	 M4e/QO6eHY0GkQh9vkj2P7Gm49dNmeCyDT/fKpJvYMqMW1YDYqIHYMoOU76mDRfvohH5E
	 Koi85YL+d4DJKFn7yI7YWyOHfiO09azdxeLZhJY/zzP5wNgsG9r3oVu6USnHsYWk7+50V
	 E2Uvw5ENwnqW6Mn9XAIrhGWhCpe4D4j1ThfR6L7DWLHl8OLgWBHUhTcqv9sP/JnuJr50k
	 VSU6T/HP/rTOvRLh1Gor9sBqsV9tPzDLxT3uSdahrFkP39SAgp1ZOCyfZ9BgJVGtHLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361608;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Jkb9NI+k0FCevXgV8malc69/wUmPDp0b9g8s62krobc=;
	b=Uacvj/FWnk0kTYH23suk9pRFXnjnnXR/7gGFlZO4l+Rk+ylFr4KO3wJeI4fh2gf+r5Nu
	 fVysAvXPK2/x3RVhbcs1uFNB6GVL/15PqFTPuX69GmYZzgZLElWVCa5vdPQJ2WP9fTVcZ
	 9vMa7BZuyxNz8PxMHb6dHNaSPk1y4qadz9tUHX2x3KQHCfyunTyXi6dyrSMteLm+ysTRk
	 kldPRWkkrHRKDWJAzuPfqQbRiZk1Ox6m8e9UChpCRl/7ZfveYkSzuFQBaooNRwpdc9iRq
	 9KnX6hetX3LvLUMTf/RoozTd0Aa19z6Rm8f/E1GpD1oIl5EJ+nTD73UNbLSPIpI1A6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqvQ4bay;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1D9D606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 19:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqvQ4bay
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6364C1F00936;
	Tue, 15 Dec 2026 19:06:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361607;
	bh=Jkb9NI+k0FCevXgV8malc69/wUmPDp0b9g8s62krobc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aqvQ4baycD88BUZQ6g4QAxX6ZaPCriX1ClwP6AXUotG5gUqtVglzQxZYWbhDpw7/e
	 OvJU3QIZhxiQ6dss3YfBNv34TFTDWxRbgD/PT97wLhfv0A/VEeEf6Mv1JJTDlioBZN
	 f7e8fZlmOo6S7qgl+DEAdXpHcfnzhfDzys1nbWqfVTD0K6TI8UBE4gQw7pkhuCW+SA
	 +idm107KyGvBpMWIjEs9kH+4xYsCD/GU5TQHH4nteNJC21WP22ine+Ajej7wPSQkc4
	 8DV9XfWYVmW7a3DpQrFiY8vf2eEPlyaRSNkQa5TBaVXjXdTxPUhj+3yyw9SXB/JMmx
	 iKybeb+xJxMHA==
Message-ID: <sashiko-outbox-271311@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/8] ARM: qcom: msm8974: enable HSIC controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 19:06:47 +0000

Sashiko has finished reviewing this 8-patch series:

- Patches 2, 6, and 7: no issues found.
- Patch 1 ("dt-bindings: pinctrl: qcom,tlmm-common: allow functi..."): 1
  potential issue (1 Low)
- Patch 3 ("clk: qcom: gcc-msm8974: attach the CX power domain"): 1
  potential issue (1 Low)
- Patch 4 ("phy: qcom-usb-hsic: do not run the sleep calibration..."): 1
  potential issue (1 Low)
- Patch 5 ("phy: qcom-usb-hsic: engage HSIC mode from phy_calibr..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 8 ("ARM: dts: qcom: apq8074-dragonboard: enable the HSIC..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1, 3-5,
and 8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-msm8974-us=
b-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com
