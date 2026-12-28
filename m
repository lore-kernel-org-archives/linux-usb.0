Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452538;
	b=oqEJ21J+kWHHFd74DwDvJpxIQN2kkeBf62VpaTc4vxREgOqWRapCr4+M8/v8zwpSeujZ
	 MdoVCcmVK/PVwkBcZTEzr1LCX1R5KHi/VMiY1n+sdTLBVcPUSxaFFj3odq26Q6XqX25EP
	 D2YZdqrlU4uM5nXWFz4JK7hx10C7Hi/YCUEW4pmXo7Xx+5otUsCiJFQ1aYa7lsZnyhpzS
	 gOJJDepJXtdOfBAtHMUaqHU7pHVPPveL7ITIV1RhOYJ76RqS0FciQ0UCRoPl8br3S95Kc
	 md7yzLomD7OSR1LJiQsElVFvVIHwa4UvvFboGVSO2Jn6qk+swPGr3158tRusqS8S0FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452538;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wKxGLwSWa6dYwMt1U1pZw+vzE4lIS2/h9FAkJIBri2w=;
	b=onh4m+xFSKDSI3ibPecBRHY6905TJnKcvYOJCc/Y8XfqZY7TOKMl3ZRoSgJkf6tadp4E
	 1fAqW6qtqCVRijU6xOQ/tt8rWDYbAATaCLSidXOWiGXhX4zll6Y+CC5oXYL/gh5+GkZ5I
	 JV7qz/lVmrvHcIhLQmknydPwLJC2nZQ9xd7+2pOBY7OmksZZCbhvv7zVmsEAgZK8U9Eih
	 pulzeO6yUB6JGVXHRyHwPrqe042ROE8VX/b1q7oi+RmYIeE2PcH6ZTi6/uWBUT71z7Txg
	 cwEp4iJVMYIIX9AZNsbVBLTxJ6T/hn6QfyFQ9zAzhxMSNuw0s6k/bFcRY2xzfBMyXQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bC+LNTQX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D393D606A689
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 10:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bC+LNTQX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E64F1F000DA;
	Mon, 28 Dec 2026 10:08:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798452538;
	bh=wKxGLwSWa6dYwMt1U1pZw+vzE4lIS2/h9FAkJIBri2w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bC+LNTQXT4q9dmKI6RiImepyFcZmZo06hBIRwpBidFLGU770VKoFbyxgdWhLJLy42
	 FMrir9TWuZMDo6rOLczloN6k7Ib60mdv4g331cB9tEc8virENQMbbX21pmn94t4TPZ
	 BBWk25LgpqK2xK4jc/8Tbek2zoShgB6dgTxVs/v9peQqcZA+jQ+g43+VUKYzRKEi/L
	 BKNOUP0Ag6CxGZNEp6V7t5jkcXuES4pO1YdbbV+Gr74Uyaqzy9Inn8c7OaLq/bCydF
	 0bSS/iEqedG8MP2idWYJ9EYpyroJyFW5Pd99qan36lad24mOMSaCCf/wSp6rLXUiYv
	 u8CrfNLxnNhow==
Message-ID: <sashiko-outbox-290203@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] usb: typec: Add wakeup support for pmic-typec
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rakesh Kota" <rakesh.kota@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261228-add_wakeup_support_pmic_typec-v1-0-620b971aa401@oss.qualcomm.com>
References: <20261228-add_wakeup_support_pmic_typec-v1-0-620b971aa401@oss.qualcomm.com>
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
Date: Mon, 28 Dec 2026 10:08:58 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("usb: typec: qcom-pmic-typec: support waking system f..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 3 ("arm64: dts: qcom: shikra: mark Type-C port as wakeup..."): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-add_wakeup=
_support_pmic_typec-v1-0-620b971aa401@oss.qualcomm.com
