Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294868;
	b=TyOKg7YR3/SosaS57iLnLSzcHttW3nIlWDA9Ffdgwv2RGFjVZAL8w7YMbYIu3fSuQa8P
	 SZovsc6oviosjTSHNLgK17ERrPDZBhEedxoRAzRqtRL+ALr0SUzCFJoxzuV7fofFkVP6e
	 MDo6ovJPVVfBPbrdjL76BMhrE83QwXQm6D2xWCrKrzDsozssPAvRykG34Lt/J5SjhmRhq
	 nYYRpKnEYr6/VliR8JTpTAJt8S8zbcsS1O10QmGNw4rgky4c/PZjLeSUd90KObN0uxGVC
	 HIf/9/bCmqahE8dTF0ocYyLI6BGB7Mb/7NgPtw8u9e3DTA3ksCCPKdYtuox8BVVdLcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294868;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m06T0OTWyxaSXut6QUjtlg5N8LhKHRG5tnZ8dhMZlL4=;
	b=aN+C9IMvJK1Mc4WZs35DKGLheoiM0NQ+tKCFyWEN9D5iTjkcldcSrfNq/rbmHvYbsiE4
	 l5eJBv8LsZS3vc71Nu07oprkr8qtxm/E0sGoA88X1ddDGCJU1h/Fl+r3ppej6b9XlYi0q
	 MVcTS3Ys2zdXh5ZYkkdgbUBiBgvudD1LqlsuI7gR9nadOUpb7EdhsaArpzZYpqaSNfqjo
	 853JKjNGuvtXkuTDldbLywM9D/A+3xMgYWDMDks7thzExRZkiftHqbrSJBKVtteqkfole
	 lrJRoEbiV2j6OWRgXuV6toWdERyK01WcK9ifrMz2sSBHzszOT/gGrgbm7P6/vKcTHMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YwoBorV/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 449A1606A323
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 14:21:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YwoBorV/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3F901F000DB;
	Sat, 26 Dec 2026 14:21:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798294867;
	bh=m06T0OTWyxaSXut6QUjtlg5N8LhKHRG5tnZ8dhMZlL4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YwoBorV/n++wXcr4JO1hpELzhrKbV2Yi9jPWFrERAfOXQbkDhAcZZ+MEoOwyOu1c5
	 fNVi9h9g5CSh6ShfeXtAeLhyiBcLKNcp+sK/1Dr4JUKaWnwOiAFN4QNbR6AxfkzuP/
	 L+aOQWIKN4Fi6DqPf0n5/3PvM75wKjG1KA9XL/eKlhKqqjSwBcsQAeXPM6fB1/p1iD
	 RYmj+ifSiSh6vP1Ohzhxervcr3u/87BrjGMCUwdw3sPjxCuZebpGT6xi3oX26/QvX3
	 QpLil8WlBnKIWlKxwga7i4uM+40n/wqm5JC0zj5P1u1Y5TFtnTVnHBfvi4DsqygTln
	 FpY+ZOUga+hmA==
Message-ID: <sashiko-outbox-289028@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/35] usb: typec: ucsi: glink: merge in altmode
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 14:21:07 +0000

Sashiko has finished reviewing this 35-patch series:

- Patches 8, 9, 24, 27, and 28: no issues found.
- Patch 1 ("usb: typec: altmodes/displayport: set the mux before..."): 1
  potential issue (1 Medium)
- Patch 2 ("usb: typec: altmodes/displayport: don't enter a mode..."): 6
  potential issues (6 Medium)
- Patch 3 ("usb: typec: Balance the module reference of an activ..."): 3
  potential issues (1 Medium, 2 Low)
- Patch 4 ("usb: typec: altmodes/thunderbolt: set the mux for a..."): 4
  potential issues (4 Medium)
- Patch 5 ("usb: typec: ucsi: displayport: let a rebound driver..."): 5
  potential issues (5 Medium)
- Patch 6 ("usb: typec: ucsi: gaokun: leave the USB and safe sta..."): 2
  potential issues (2 Medium)
- Patch 7 ("usb: typec: ucsi: glink: check message data sizes"): 2
  potential issues (2 Low)
- Patch 10 ("usb: typec: mux: nb7vpq904m: handle the audio and de..."):
  2 potential issues (2 Medium)
- Patch 11 ("usb: typec: mux: ptn36502: handle the audio and debu..."):
  2 potential issues (2 Medium)
- Patch 12 ("platform/chrome: cros_typec_switch: skip the modes t..."):
  1 potential issue (1 Low)
- Patch 13 ("usb: typec: Handle retimers in typec_set_mode()"): 6
  potential issues (1 High, 5 Medium)
- Patch 14 ("usb: typec: altmodes/displayport: reconfigure when t..."):
  2 potential issues (1 High, 1 Medium)
- Patch 15 ("usb: typec: ucsi: handle the Attention VDO"): 11 potential
  issues (2 High, 9 Medium)
- Patch 16 ("usb: typec: ucsi: displayport: follow the configurat..."):
  8 potential issues (5 High, 3 Medium)
- Patch 17 ("usb: typec: ucsi: displayport: follow the PPM enteri..."):
  13 potential issues (4 High, 9 Medium)
- Patch 18 ("usb: typec: ucsi: register partner alternate modes r..."):
  6 potential issues (3 Medium, 3 Low)
- Patch 19 ("usb: typec: ucsi: return to USB once the PPM exits t..."):
  6 potential issues (1 High, 5 Medium)
- Patch 20 ("usb: typec: ucsi: thunderbolt: acknowledge a mode en..."):
  1 potential issue (1 Low)
- Patch 21 ("usb: typec: ucsi: thunderbolt: acknowledge the cable..."):
  2 potential issues (1 High, 1 Low)
- Patch 22 ("usb: typec: ucsi: thunderbolt: support PPMs without..."): 2
  potential issues (2 High)
- Patch 23 ("usb: typec: ucsi: thunderbolt: follow the PPM enteri..."):
  5 potential issues (4 Medium, 1 Low)
- Patch 25 ("usb: typec: tipd: use typec_enter_usb() for USB4"): 2
  potential issues (1 High, 1 Medium)
- Patch 26 ("platform/chrome: cros_ec_typec: use typec_enter_usb(..."):
  1 potential issue (1 Low)
- Patch 29 ("usb: typec: ucsi: configure the port for USB4"): 7
  potential issues (2 High, 5 Medium)
- Patch 30 ("usb: typec: ucsi: read the cable again on a Supporte..."):
  10 potential issues (3 High, 7 Medium)
- Patch 31 ("usb: typec: ucsi: add ucsi_registered() callback"): 1
  potential issue (1 Medium)
- Patch 32 ("usb: typec: ucsi: add a quirk for the alternate mode..."):
  2 potential issues (1 High, 1 Medium)
- Patch 33 ("usb: typec: ucsi: glink: simplify notification handling"):
  3 potential issues (1 High, 1 Medium, 1 Low)
- Patch 34 ("usb: typec: ucsi: glink: merge pmic_glink_altmode dr..."):
  20 potential issues (4 High, 13 Medium, 3 Low)
- Patch 35 ("soc: qcom: pmic-glink: drop separate altmode driver..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1-7,
10-23, 25, 26, and 29-35.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com
