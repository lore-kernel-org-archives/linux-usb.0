Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462797;
	b=K/nUGHLN3xxedgm+NW7HK8VuSl4ntIrdHhSyqVrD/a40mnBGqQrwSKginAqHEcKqt1hi
	 4jU2yW/qWGlG5IfkUgKYXvCga3FRqK5EswwyPXCqY4kPrgg7T5vLuKdkVPaghFwY29AgB
	 KoSfD+VeEVtV+9b4DqsSvhFc/fNpXCjUVSFzjrezjk6xLry2BOnlYc+0MD/BAb+kHSPZ1
	 Hm/JzjLdwF7BLov9y0BY9se4+wOpdB3GJPE4hBOk7wW8z89QF+hKcPx/ct3uSxUf1Regf
	 D3qosJB2gvmiQ6Tl8X754/fDjY2/X8pTf93pUGVBlzfWKPxW5rhDs/0lV/OG81ZYVeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462797;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=hX6MIBG6cqOqcFQda77coVx5UJftPRDTutKU7yIUjKk=;
	b=VKA2nQerKch6mPkpdI723Mu6bVrzzEWwgIhvBS1Yj1cSHTty6U7GovHyXvbqokmx7nW8
	 uVemYKClgNltTqU7GxFymtIk08djXyWye0Ap2Ngb5Gcw0TjiY38qtlS4uNCKEYdVi9bz/
	 Xc9tnWpMVazDrOSUstkEnQFEcq11Qd5Yb25xai6DY+c6IFJnkZawQ6WtVTRLvj28m9Ddb
	 bmlA+ceN4q62x8Shv1tSetKJWh+gBFbhXz2qnON+/H/BKPTPqSRJL1pmB0pOdRHly0lxw
	 QRP0ytvry9bBSQuduldKhcAidirmEtdhcbZSjznKovrFLiLBUQNHXlncENfp5ohW1ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bbiFu22o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E748606A684;
	Mon, 28 Dec 2026 12:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bbiFu22o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2C261F000DA;
	Mon, 28 Dec 2026 12:59:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798462797;
	bh=hX6MIBG6cqOqcFQda77coVx5UJftPRDTutKU7yIUjKk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=bbiFu22om91zwf3iaXr9hjDMB/LoP/XWVuVP2I8F3guzSc/ATSjgJq3jLGYVJfzWz
	 9lqP1N8mCMBGfEsQbnBP74I9LEH2fmO4icqdOIieJ5Bp6QmaUarw8YF4bo61q2kuFq
	 C+TXWjwy8+Bl6y+mixWStUY+cc4GVvVpskjFiWJwPO6RHPIh0H+feb/g0feM2pvJJd
	 6AHO+RDpknZUonwUwJlGQtsY5TLfUTavDUD8Uybfbf3tu1UYJi1CwKWzAQtqHDcaeO
	 a2Fs2a72+Csioi6glFa2+5c0AcJPfJN1neozx1EyurUe9WxkDI/gtRSUP7hQZhYqp2
	 oO7KPQVrG5ZIw==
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
Subject: Re: [PATCH 1/3] dt-bindings: usb: qcom,pmic-typec: document
 wakeup-source property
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
In-Reply-To: <20261228-add_wakeup_support_pmic_typec-v1-1-620b971aa401@oss.qualcomm.com>
References: <20261228-add_wakeup_support_pmic_typec-v1-0-620b971aa401@oss.qualcomm.com>
 <20261228-add_wakeup_support_pmic_typec-v1-1-620b971aa401@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 13:59:52 +0100
Message-Id: <179846279237.103090.14734913121991678637.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-28 15:29 +0530, Rakesh Kota wrote:
> Add the wakeup-source boolean property so the Type-C port can be
> marked as a wakeup source, allowing VBUS and cable attach/detach
> events to wake the system from suspend.
> 
> Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml | 5 +++++
>  1 file changed, 5 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
