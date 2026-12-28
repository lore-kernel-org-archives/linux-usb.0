Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462819;
	b=VO0Se9PgPNKVjl6REokZtyrDa9AFfQB5K+ibr2QZwv72IEEtNpzO+4HhDe8QdE6GeTyG
	 KKKvTe+NB0AqVMmIWSbz4EoSqWkA3B3gkGvOhb8qhqagPb+nQTf+1caGf1A3ewZf9YO+n
	 IffDtvRdoxWQVOerBojOAi3o6qwChozbZsBnFs7gAZJTMDJl+Ja6sQ+0Utuq2aCM5dRE+
	 GSrskQsLQUyp9Pgf5YkaoZmMb+XdX4A54is28LPX2sxL2ai3l5mjF/MPPrQ2qqgwbWZB5
	 LopOREfo3CXLcQTsSNeySgNT/Rfp9xUxXEEYmwMZpY5g1eKU9dmnijkYsZf8SPIbTKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462819;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=M6FHx7s1Uy2MTYiJJpfqVzzYoR7AxEzcPs92ulNgorY=;
	b=n19I4UM5msuHC5VIRAEPYIQFoH2Z8BXfHoClfgX1Cwo7XSpLnRAFlaC2Y5COcJcafN7D
	 lCpg3dZO+dF1XVM5e/QUppCuy1oiQkFEacoYaaxCVkU8rxXfV5LGclzu1OJPkmFzc/ZPp
	 DtPkwZEbJpy3F+pKHWuk3rQunPZpETuhuQFnhTXAtkmVXslbBDRaROwfXV1kzG9A4W6ds
	 PC7iB/b9aBVKcZeE1LUhx3EUqWo960XJfRR5vQPpotthk1iGM8LGhfUMT984Ms3gNv1s0
	 lgq7cCKYZvtwQxIWMHPtJwvcTkqqUnaK9YY519O6iDt+EBJ/1bbQJlkYU5pbR5TDjew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PpM0jTzt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0486606A682;
	Mon, 28 Dec 2026 13:00:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PpM0jTzt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C9CC1F000D9;
	Mon, 28 Dec 2026 13:00:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798462819;
	bh=M6FHx7s1Uy2MTYiJJpfqVzzYoR7AxEzcPs92ulNgorY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=PpM0jTztmrweUncLvrA2jmdloN1v0otS4MFqktwBYUz2XC5SkQCscctLt/g3tVmTl
	 Qy1vhvp7fPq/mpM3gf4prVb0akXgekGcM9Xa/Y7imyW02xZDEdG6IHfDUO31htZlIJ
	 AfITAjxSH2QUZwTde5Jco7cEyuGcO/uiDCf6c0tdFy4fn2f/UlOjH/TwH+/acoYEbK
	 EFpXDOjICLSGb92isAstJCHDnbpKrJqxiCiw3KvDlbeV/fN9YlIrMkXzrKH7oMTCAX
	 RuWcTkXv39b82SjRKfn0Ex7VVwKP7J7MATkXyAzQIMSsksuVW8IdH5NPR9KBEZ/MvD
	 egYCsai78KWrQ==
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: shikra: mark Type-C port as
 wakeup source
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org, 
 devicetree@vger.kernel.org, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>, 
 Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261228-add_wakeup_support_pmic_typec-v1-3-620b971aa401@oss.qualcomm.com>
References: <20261228-add_wakeup_support_pmic_typec-v1-0-620b971aa401@oss.qualcomm.com>
 <20261228-add_wakeup_support_pmic_typec-v1-3-620b971aa401@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 14:00:14 +0100
Message-Id: <179846281453.103090.17697855941676714357.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-28 15:29 +0530, Rakesh Kota wrote:
> Allow VBUS and cable attach/detach events on the Type-C port to wake
> the system from suspend, on Shikra CQM and CQS EVK boards.
> 
> Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts | 4 ++++
>  arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts | 4 ++++

DTS cannot be combined in this patchset and must be split. Don't mix
patches from independent subsystems when you send something explicitly
targeting only one subsystem.
See also: Documentation/devicetree/bindings/submitting-patches.rst


Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
