Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810106;
	b=c266Ztxx58fkP+Xo5ZEDp6YRAwb/A4KzC0QLqBJUoUgLoaqXMGNONJfSkpkTJJLXcnch
	 fUpfSvl3QMKtXmvqg7vqmSgpsHp3mKMIB5lDKLRnHiVAQYacipSKdK/Zm/kDEAXvN4BPG
	 3T6Vf4uavWkfgg7ZSfQYrjgfHK0rpuTULcj+E9J1mpARpAhwy8R0xYelJYN5nf4tBQyiU
	 rVdfAjhP0lCRXjKbGFH/zEfKdtejG2L3THzAO1gYSVwGbDwUP0VhwBGIS9mtldCCaeACB
	 5aN6wBF49IVxJEfbpB5dMkRPGM2R0a5BZBmcfc7k5vNrFfEju7me5A33OiOJvfWR5pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810106;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=6ySAKuXgBzIt6qj9kBNL2M2tWrx5eaPVgLCTbAnu0TE=;
	b=1Q7XGy/audHeAAtltw3tpshpytR2nTloIfc98R5yFL2UNza0zxcTnRf0uDC8TF/miilH
	 jnb0f8J4laRL7lJ9+VPhrkhiIiVTRdMuI4xKFOD9N9tQzT/goMJaZ9hRa2gKA/AALoTZP
	 WS6omvfFVKdDuhz9byFXal8HrRTFjlSVwTIqY81uMRQObJmZwMA5YEYdXgPZJap1dYwHq
	 Sub9I8Pm+SC/fTrzWOMGmZVHCWw4mypw2wCPLUxNRcFTsbl5phddvy2AKYgeusppOrUjM
	 ExRYDgWY/DIkxyuaAYdRWtCwUsEFVXbox2p5lDWZw/rjVtDRUEjUCpgDg3j3RajgzJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=DlcTUzJ+;
	arc=none smtp.remote-ip=54.240.8.53
Received: from a8-53.smtp-out.amazonses.com (a8-53.smtp-out.amazonses.com [54.240.8.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8AF2606A32D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 09:55:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8AF2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=DlcTUzJ+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796810105;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=6ySAKuXgBzIt6qj9kBNL2M2tWrx5eaPVgLCTbAnu0TE=;
	b=DlcTUzJ+/YfdaUqtMbPuRBg3S79a6kZGethW5zNnjwghctD2tdh5jl9Cmwsu+++g
	d7kXKTBgfT977Dm6MJ6q2eVOLYxVwsGscaWbKYP+TPK25BYYFfJHc3cUZKjSY1X+NmJ
	B9uitCi4NlR3T6B6Ak1zh1Hg9+RARKkhBZlrvqBk=
From: Customer Billing <support@mslogicmx.net>
To: linux-usb@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8C=E2=80=8D?=
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a3a60a9-b9ca0432-5329-4eb5-a9a6-5597332504f4-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 09:55:05 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.53

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8D=E2=80=8C
