Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246290;
	b=ddkb4RDNtlrvIZTUmxD7ean6a43ajPY/Qx6fk8GlI0lSe/FnW9NPhf6Tl09B04TsdDlN
	 RorkYciDVMNNrMc/N9zv8lWfFe4pg1BFVYDEViqwMU+7iKtgNpLrP0j9nBD0oR0IknoIC
	 KxQQxypruvJHq+Y8hKIU1ZMBvHQ/9ohWxfXlmy2YgTNxYRPiS5dfc0TsYUBjNWq4K76Qj
	 625W+Ouo6CzT7m77vmLDfxSMA9GrdqY0D4ySqUeY+GetQYCeB3rXDMCfqN6n7kAx73Tm7
	 gIKteq3Yl0r/O60QqC0ut/oW365oX33vtkeFg8Nv5TLI2kc8vBpf2/UMD/UiVHNZNHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246290;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tvbn9vda7tPbK6Id3hOFFta14eSm7gTqr6BGfpNwFYQ=;
	b=FoN+E7rnoeLPif28DdgNnLvrVOLPuZaychmGRD6ZdmwqTOGa3/deijuwMvKWn5876hgU
	 U84lYg6ckoWyC/72H4oEdc58dOBO9lkKdNxZS3sETVUqoF4/32FjxdjWhKMOYk1V4OJR+
	 grNg0k8UdWemg9m0QEpJpSER+cGFksiBDNynOOfbgp+3O/hYrvOK0AxytXJGjn/kIs62h
	 zZ5y5PhV2Gh9ZY3yBvxUdppSOBY7bsPc3dyXRN5ZHb7CsX5tE2KnySo/PZ+RWEuQU/NbR
	 ew5dFSs0vweV/cKhWdMgXu8EUSRy6tW3OqMJHeP2UjdcSQBlJogCxTzpE9rbgAE3bUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QipYxWBO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED3D606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 11:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QipYxWBO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22E841F01564;
	Mon, 14 Dec 2026 11:04:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246290;
	bh=tvbn9vda7tPbK6Id3hOFFta14eSm7gTqr6BGfpNwFYQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QipYxWBOePaqX7qu4TlYHRYh6Dul/B5ovU6SxNHE2X2Usqj8HmeRdUBdg/M4sNFFw
	 SvhRwjkhB+9odNC+NuymeXWMK5YNNCaJ7Fw8iL7TcIGPi7hxvQNghxoF+qiP3/NIU8
	 mFS6c16dDYuIIIjfLWHvy2tnLf1HtM9kAB+XXSmiXHJQIv+M3vGWR9DCFTVOFCSlcV
	 y+oKeqL0Wd7Nh2LN2DbCOgsltnoXLlr7DPhIOC3LeryUhZVsEGciZ+2uzxzZn0tST8
	 sXesiamJ78lV3CFTo+PgOtb2HSEkJ5YixRqJgnooVbewdEzUcZQwhSERVhkxU/2acR
	 j2QhWPAiO+IEQ==
Message-ID: <sashiko-outbox-268379@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/4] thunderbolt: Wait for DPRX before creating the
 next DP tunnel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Basavaraj Natikar" <Basavaraj.Natikar@amd.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214104633.2490836-1-Basavaraj.Natikar@amd.com>
References: <20261214104633.2490836-1-Basavaraj.Natikar@amd.com>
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
Date: Mon, 14 Dec 2026 11:04:49 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("thunderbolt: Do not handle DPRX completion while the..."): 2
  potential issues (2 Medium)
- Patch 4 ("thunderbolt: Defer DP tunnel creation while DPRX is..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 3 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214104633.2490=
836-1-Basavaraj.Natikar@amd.com
