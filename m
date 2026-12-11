Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008269;
	b=mpDx51qMhs21krsSVCeQ/iBbf+Ju1QGH1nP0PylBhS17ebQdK5QYlCrjCt2tKZRxglVS
	 DeeNZugBoP0Et9SafI95pKkSvavI9t6XDNgF1NKoVDQT8GFJcM1ozLJjugnMcdM702V71
	 FLjsj46EbHIhT2ExlpCccLjv7t6Hz9GQEqWNjK5YwHFeLQshlrXx9CKe2iIm6xFM0EIOR
	 3y0yP9FU9EOeTR9KE5s/kzDdhAtfhYCShOIUJl/noM28ymvTnrx+aGBaWNx8DUgOBMcrf
	 wgdSg53TxOeO3m7B8hSofE8oJ3Ps+indHFXtOSBg44dM9LMrXSzXaTKZVDfdn8SWnSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008269;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NDvllbxqlmFjhLMNB6Otyu9xOpVNfwcsL8VQA8Ons/c=;
	b=qi3KWtOgM8fii2nPvJ+2GMRuRyvLI1gKNkPMxvjw6hyUPEZ9lytUmsm5hFMnDyajkAm3
	 V//WpWmb8TmMRha+x9o3E35193NNXLkjtk4l4TW+mI4YPyS+FTwWGS5zXxfDim29zLiXm
	 rL4emNROBHQ7z6obWbTQ9h3jFhO1Sq7BRWOGp0scqWA8JPLLfsyKGOM2IWpxrlIRbA269
	 kDM240mrsAB4oIVOuVKxt+tc58sm0XzAho160JbA2w3eKB34UNjLFgu9EYUUH0xbLXXUg
	 vHljpf6Y9Fg2wl8kg7TfCRoJ1LR/mQ/zHIemUtlGh0t0Y9XmDcsa9AUmK7oBSlzjz7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJIFRope;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 787E5606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJIFRope
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 425561F01562;
	Fri, 11 Dec 2026 16:57:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008269;
	bh=NDvllbxqlmFjhLMNB6Otyu9xOpVNfwcsL8VQA8Ons/c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SJIFRope0fQYi/JZyINyI6VEfRAij0yLYRRmtGfFf6QZur7PSsOYfUKX7FVKHUc7W
	 KFBGG5tbYPMZIfYs8tjTXO6ZTIsUDPEyJCI0/QvVRb3oP6HevnExtwDA87Hk5nhemf
	 TDEe3+X8P5KuuXwEVw3TQSyQl8BZ9uHNFEkym15NrL9KdCj9tfyUVHK7wxeEYnkWZ4
	 HwnhsS6y1GfvaN8Uc7KFMmdlkZVFmvix1keSDAone1L79Ry0L0sPb/vK3Gmfhc0q3T
	 pPgn8fliDUU/qecr4OASTRFb7Xi0tzbxdhtM5BkgxTgvNUEYrcZqsVhzijsEKlKIQA
	 U0rkgb8U++hLg==
Message-ID: <sashiko-outbox-264032@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/7] soc: qcom: pmic_glink: Deliver notifications
 from a freezable workqueue
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladyslav Tymoshchuk" <tvlad744@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261211161608.1773-1-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com>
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
Date: Fri, 11 Dec 2026 16:57:48 +0000

Sashiko has finished reviewing this 7-patch series:

- Patch 3: no issues found.
- Patch 1 ("usb: typec: ucsi: Clear the connector state on unreg..."): 1
  potential issue (1 Medium)
- Patch 2 ("usb: typec: ucsi: Disable notifications after unregi..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 4 ("soc: qcom: pmic_glink: Deliver notifications from a..."): 5
  potential issues (1 High, 3 Medium, 1 Low)
- Patch 5 ("soc: qcom: pmic_glink: Report wakeup events on behal..."): 1
  potential issue (1 Low)
- Patch 6 ("usb: typec: ucsi: glink: Wake up the system on conne..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 7 ("power: supply: qcom_battmgr: Allow charger changes t..."): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1, 2, and
4-7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211161608.1773=
-1-tvlad744@gmail.com
