Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492356;
	b=VCevlG71dmumGQCjVcXrhkOtwb1+o63qEfu+g2xhiIooq152zK/5Ff+xlLk1IedcAtI6
	 n6dLwUl8E4vE0jblDHmCoHOXOPlxvABbfg6Uc3e751yNwpM+8uIJCl89Lm9pXsnqseQgR
	 J6SAbxuIE9IEFBX3YljmEal/2kVwDRmR8QQFwheQO2QZy+bM5H3quYXr8p0OoU3d7em4+
	 QbLRYp+3UAbPqRb05j9sztv+sB6syp/5jPfzJA9F9yyFKxy6JCs8GODXdH/UN9WlTB8sF
	 Rx2Wq4g+Hjkdw0JxJn2NcFHKjplGgFxChd79XLMv+oFt5Vdd7ZDSTRT8V8DwA3lE4hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492356;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hbgufotCeuFc2FB2LXJEXQzVXQQkwTvH2nqDjTPQMPg=;
	b=Hd5uv5gJiAea2TYQpc0XTrg5CmvW4dHAlQOwayA65/Kykac+j3m2dsWr+GrlFvzd/XQo
	 HPVtQY4A6sDS7+1WH7yODVLVD4fnS7BTy5LosO6gCy/169dwAOUeDnQfLGJ/KBjseeDDy
	 6Ii6n8xysn9CFVo9iAHAu2soQnqGtLP+EcRp0jsjflUG/thOljN91/UhjXNe9qRlKJyVl
	 hx3uLnG8mYzhzSVP1JUn0gszfNkBPRtxEsnJHi6fitP5VyV5VrOfNKgC4JEVVmQOhUX7U
	 8lTH0VNDDf2K2bOgC1tPStVuqFEUObKs4ZY+ln2Mo/SHE5gR0PCMjL783VlfSJ+AdmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Un3baPnH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D685C606A31D;
	Thu, 17 Dec 2026 07:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Un3baPnH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B17C31F00936;
	Thu, 17 Dec 2026 07:25:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492356;
	bh=hbgufotCeuFc2FB2LXJEXQzVXQQkwTvH2nqDjTPQMPg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Un3baPnHZXJe+zeoGthAwIDLfMWUyzm/Kp7xK94X8s70yLaHEhSE/+3L3dGYl2O2B
	 LtmGseql6fuLi4XWMoGcHNzEvq1G3nl5HdyB9MR+axJkRvtaAtW7BWYpGTaHm07nnN
	 EfDgG8t5BoDHN7RbXBaTdVTXWJ/RfrAMqFPNEU7YhedmETVariwhPqwFSZqqH2Te9E
	 cIlxqHAdThyg+sTAj9cPu8HswbMSXi1CVRDASFs6fbzeV0KT2rOutfIhg2sXDtqhJ9
	 CyF4uPlK48qGSyBdLez2Bx3DQETQY3fBB9e8GHVIpECfO9E7WEUkOMm+8e1EeZrLf6
	 fiAwIL3lBTtGA==
Date: Thu, 17 Dec 2026 08:25:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Xu Yang <xu.yang_2@nxp.com>, Peng Fan <peng.fan@nxp.com>, 
	Peter Chen <peter.chen@kernel.org>, linux-usb@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v2 2/4] dt-bindings: usb: ci-hdrc-usb2: allow
 required-opps on qcom controllers
Message-ID: <20261217-chubby-frisky-kestrel-b736dc@quoll>
References: <20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com>
 <20261215-msm8974-hsic-chipidea-v2-2-0e15b4f3ce6c@oss.qualcomm.com>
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
In-Reply-To: <20261215-msm8974-hsic-chipidea-v2-2-0e15b4f3ce6c@oss.qualcomm.com>

On Tue, Dec 15, 2026 at 08:45:05PM +0200, Dmitry Baryshkov wrote:
> The HSIC instances of the Qualcomm chipidea controllers require the
> VDDCX corner at nominal or above while operating (the vendor kernel
> votes the corner from its HSIC host driver). Allow a required-opps
> entry so the corner requirement can be expressed on the power domain.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Sashiko comment is valid, I think.

Best regards,
Krzysztof

