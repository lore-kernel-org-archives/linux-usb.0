Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318548;
	b=ySUaPl+wGWHgDUuroQv4gCODQrbMlVDF9s/cqpvC19pIwJin528NzIFoRhu69/rwQJi0
	 ufzA9LMn1qL93xjHlWzQZOrnxFgPts9BeMs7BcVxCfDUy/Wf8SyHjOKjnnjytjzNTOaGQ
	 ILuSFOD8B0+muZUcOJtV7TGa2gUN7Yi3v0qKj8dPbTu0t0Yg9bN6FEHiSVKso7uGfS9RT
	 i+DZyIy2rsT5O+Ar4s/y2EhT7hfdoQSex0n/IVyOzV3FOQKMkZ4fJ64cnR59dZbBXt817
	 uiTmQHvCKToxrwx4WluQ5cQlcb1H8sP30LiZzs4A8Vag6Jbkn3Rznp10qb6eX8gn2bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318548;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=fYBLd4pprICD61okfdwIaEA/I22nQOPy3Gh94zORWEw=;
	b=ricpaP3d3sq6wz4fU2VhVzFh6QxB/IEn8WTNGBX68chjfvkkh+UUKsFH/i+eHKzOcmjg
	 FIyeM9ucZyu+MN+7M7NIsfYGqVfi9v9NOf3IosfovYnG9UnNcKXjLefU7cgl8nEkI01sY
	 Bp0jhOF63uBN0lWVP62oIV9RfmNL6p1XQLsVqF8YYLSEwIpoPCSvps2tqvkjh/OS9nhSX
	 Hyauxn8bsU5ClAdqw9LbJZpXISeiT33XTJs9hOH168ZidARoOlDKH2n3rh8/Sp7K7NkJm
	 /zciPJDUtSHEIIZXwviBuWeY3tWpXpinZiKg7zvRdFMrOet7/ek86GNVRXxoyvItr1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=d84IldJh;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74453606A692
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 17:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74453606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=d84IldJh
DKIM2-Signature:  i=1; m=1; t=1796318544;
 mf=PGFsb2ViYmVydEBnbXguZGU+;
 rt=PGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:nGV8rUP9X7YsrbPjZZ0n+hOILRw1
   TtJAF4Jmf7jR3XqyDv534TNYNImUFEVLaJ1JRI/D6vHGTL0lSxcMqSBDBgX/98CxuSCuDXZ31YU
   sEGGEwMdSD+csXmJF9J9tezY4j47IU4X2sa+ibolfH3ynpphV1V0CM4vw46gZQwn112EE3HJ35y
   +nkncrvcGucpNpsOBZ7kYRrCeQa+0Q8R5O3Tx4V7e3YPVik7TNGslLpmTL9GjRHvzBcWBa6umSi
   iJ4w7HclLn7lQzXVDRHMh3Tvxc+QVGPrqgyJIDRe3zZowKzp1aYjkltbDUrnFYeVI1mJFT9Om+3
   wVO3JAM1EsHu5w==;
Message-Instance:  m=1;
 h=sha256:
   2C5hJWXWDKdX6JbWY52DPPN7+4A074TUbu6Dd/AZQLw=:
   L74VWu8y8ZjN1IoZqDbzCXeYGXeDe6IZne0GucwGLLw=,
  sha512:
   V2QEKqJkeXv2LS9lpHL/JRfHAaNowTI0xGYAi1/WJl5ZKmmnaP9BSORdeLZTF5HD/0im58P4ozqfKd9n5rd0KA==:
   Fh0zeBTna7jwmBZcbOj/WY81/SX1nIw5QUVqw1nrY095FaFrH0rG/f26vKlVQmwhRE/o6kBOmUk9vRE8720wGg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796318537; x=1796923337; i=aloebbert@gmx.de;
	bh=fYBLd4pprICD61okfdwIaEA/I22nQOPy3Gh94zORWEw=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=d84IldJhK1P3w8nOXDDMzPwfkES+i7Vuo8o9IE/QbgvqJ+onSgky67LqkC51juxW
	 oGDB2sZ2sKrFyLLTFtb0wAmNz5O6KxLmDfqRN2mrQLYKRQHWCj3BIOx/0Iw6tFHiK
	 FoVgWKavhLtJpSd+VZgkRAajU7kPZung1U6Y7cPuuWPZy7Nl73efZaiuOS29AgMKR
	 zqTErsoaUrFaLTYM/BW9yGIhclnH5CVrvcjVqfJBamkywUvNgZ5bUIXBHh9xSBO4+
	 0miM7AacrJQWEd7Z7IZexQuJ3S16ATzU/Nl55Ir5oGFhmOqNZy6D5pXtfee0SGxNv
	 b5oeGJ3xAGA/5z28TA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1M4JqV-1xYtOT2q9J-00CR1h; Thu, 03
 Dec 2026 18:22:16 +0100
From: Achim =?UTF-8?B?TMO2YmJlcnQ=?= <aloebbert@gmx.de>
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Mario Limonciello <superm1@kernel.org>, linux-usb@vger.kernel.org
Subject:
 Re: [REGRESSION/BUG] thunderbolt: ASM4242 fails to restore DP tunnel after
 resume on Ryzen 8700G (7.4-rc4)
Date: Thu, 03 Dec 2026 18:22:15 +0100
Message-ID: <ioZagLtoQxuBOr3I0l9VHA@gmx.de>
In-Reply-To: <20261203142832.GA953667@black.igk.intel.com>
References:
 <UCVQtIkrSxeOKGOgiChTpA@gmx.de> <aKbuJz1YRx2cKPx0izq_OQ@gmx.de>
 <20261203142832.GA953667@black.igk.intel.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Provags-ID: V03:K1:iuBS5rZm9welaGzahPcJd3rArLx0rMHCXOZOf2c3xSGqSk66Neq
 QyMPaD1Sy4Uqss+AN8Pipby1C6n9/Qsq/lWmz8pjqEZ6kbBxiW3EJSwYaJqM1uDq1G/4Gi7
 MISiYma3806AR14W9uXmhEBHrDjKk0zf2QBEdUjXMk/C7Xtf+KHrKpoMPQFRUVYT3rJrRoY
 YY7dX0aJpYw1jGeSeOlFw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:DArfzYQjt8E=;YzFH8+JPZp/bokx+Up7eoaMrZ8B
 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

Hi Mika,

On Thursday, 3. December 2026 15:28:32 CET Mika Westerberg wrote:
> Thanks for testing. I wonder if you can still give the below a go becaus=
e I
> noticed an issue with the latest changes in my tree on Intel at least. S=
o
> the below patch on top of my next branch here:
>=20
> =20
> https://git.kernel.org/pub/scm/linux/kernel/git/westeri/thunderbolt.git/=
log
> /?h=3Dnext
>=20
> Also it would be good if Mario could try on AMD as well just to make sur=
e
> this does not break them (should be same flow for all and I don't see wh=
y
> it would break something but you never know). There is small side-effect
> that DP tunnels may be created bit earlier but that should not matter.
>=20
> diff --git a/drivers/thunderbolt/tb.c b/drivers/thunderbolt/tb.c
> index 10fca534ff78..c27490b626c9 100644
> --- a/drivers/thunderbolt/tb.c
> +++ b/drivers/thunderbolt/tb.c
> @@ -3166,6 +3166,8 @@ static void tb_restore_children(struct tb_switch *=
sw)
>  	if (tb_enable_tmu(sw))
>  		tb_sw_warn(sw, "failed to restore TMU configuration\n");
>=20
> +	tb_add_dp_resources(sw);
> +
>  	tb_switch_configuration_valid(sw);
>=20
>  	tb_switch_for_each_port(sw, port) {
> @@ -3223,15 +3225,15 @@ static int tb_resume_noirq(struct tb *tb, bool
> hibernate) tb_free_invalid_tunnels(tb);
>  	tb_free_unplugged_children(tb->root_switch);
>  	tb_free_unplugged_xdomains(tb->root_switch);
> -	tb_restore_children(tb->root_switch);
>=20
>  	if (hibernate) {
>  		tb_disconnect_and_release_dp(tb);
> -		tb_add_dp_resources(tb->root_switch);
>  		tb_switch_exit_redrive(tb->root_switch);
>  		usb3_delay =3D true;
>  	}
>=20
> +	tb_restore_children(tb->root_switch);
> +
>  	/* Re-create our tunnels now */
>  	list_for_each_entry_safe(tunnel, n, &tcm->tunnel_list, list) {
>  		/*

The patch does not apply for some reason, at least partly. Same result for=
=20
gentoo git-sources (7.4-rc5) as well as on the git respository you specifi=
ed:

$ git clone https://git.kernel.org/pub/scm/linux/kernel/git/westeri/
thunderbolt.git
$ cd thunderbolt
$ patch -p1 --dry-run < ~/work/patches/linux-usb/0002-thunderbolt-Re-plug-
ASM4242-DP-tunnels-once-system-r.patch=20
checking file drivers/thunderbolt/tb.c
Hunk #1 succeeded at 3134 (offset -32 lines).
Hunk #2 FAILED at 3225.
1 out of 2 hunks FAILED

Wonder why hunk #1 succeeds and #2 fails and thought better ask before str=
ange=20
results are generated.



