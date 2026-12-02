Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229096;
	b=sGM4dC/nvEj/rmpqqYdotVjGRDtepyFufm6O032nwC1jtqrMVoca4F6iT9uYxfnB7zV3
	 pZaF9FS/wxuB/QWv7k4nGsihosvEa/kqgV2Dku64OTFq8TS7Ez0fS2eNn/hO9b/YepIV7
	 seKW7a0mVd8cQgvmrJoG2hFXO6frmqTAx0iC5dEBqL+KF4lqRp/6gBlocmDGjKpMu3koW
	 I4y9J33xCuCWSrIQlH4Bce2hsnvPPvkqwD6zO1Nqig7pd51SI3wYYyeQ9tEhPJscn7y1M
	 0Bps2DApPwvXwKCIxtZ/GvCHd21gVYOfKqiPcatQGbQCAFmZuGrY7rVitZDuU8/ZIYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
	b=YOis4tep1mpsA6RaGtcRP6vvS0RbgVeE9TUSc6VXAmVv/I1/zmYVfplmHp2qN+4O3/xl
	 LhpjbSjQl/PP5nHnJmluQEVWuTdWSC+x6EGpAt6DAuyH6nWVyi0o3sjfMU8yhtOverjIy
	 IiFveG52HBR+MPx+3tFuLEMoy+luIVSRFa2VkCOwOt9DJ/w02g1NnIRty3gytQycD6mEZ
	 Gv6Pbrvk50DdMIy1NjL/k8QMYZWVIy3fO/HNjt1rlV3MGIwiOCyMQvPPKopLZcgcw8rKZ
	 TqliijRl+vxj8znKQsM29mb00lrMkMqqBmf0y9VDxIwkkhNtlhTIRtdFsg6cGFs/rww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lYb7vWw5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8410606A323
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 16:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8410606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lYb7vWw5
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c51bf011392so1000883366b.3
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 08:31:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229094; cv=none;
        d=google.com; s=arc-20260327;
        b=OEBsio5ftQpqd/NJzNxpdxY/e+TKz+EBvqgT2iq5ANCQ1ZltLJkSzbagSX/550wVTc
         WTv7ac5xtumv2ktGcjP1DH9LfS6IWCD6wdX4d86YoLkC8NSgqcDlaeAXfrxkbF1CS4mM
         IsaZEWW/5sLgs0qWgHhSMjRrnW+fWatG6Ij9DaT1VwZsBjWBM1cALvtjdSnbWix9YjyF
         cyqYlAinGUHTSJDyf3Fsuw8Jn1njfQ5dVv1AqyMjllHP+9AOqRaxkke4oaQbe59m39R9
         318GusSZmSRkCJ8soctCfgQg/4kFG7VsOfdpzpiWO5+qawmKWTuLXufXd/5iQQ0lFMrC
         nmAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        fh=VL9sZl+n9RJP2AhjUo9oqhxZ5T354Yd1wmz0ZADHQkQ=;
        b=G3uUayu/2qC6uwUrq3dL17j1N/N97fJSD3GGAiz7D73Xn78UjMzCFxldL57ZAz2nwk
         LCBZ8TwS1hRPRDYffc/yejPDiZFngAZcRiEn+oQSJGHMJdoAWehMkhDM6Z3Tm2b9Z1w6
         Z1O1nTSGWmyH6js5UCLvkoQZIndpwrRxtFOTlZ+uos/033Q0MPRCvFBucUCv5lZDkh9J
         Z5VRe+/tk9JTHNOjTqHRgs1KvIyhBpbHkookmHugBr6gX02ysChJ4otXkDSkfKmiFVAJ
         rVW/KEvpGBwG4dpmdWKij8mPRz6jbmWfkKzygLLwfauIUm1VeIjocDhcvMkmysuWwjR+
         sEHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229094; x=1796833894; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        b=lYb7vWw5K+us0RpAfin6vDglY5oMTp5H6+xkhFh60bUZAePxeeAvZoR6jVLT11hAwn
         funNd8FxtVkrP5arMdQ5ZZxrTBGit42JuXyyrKqZRtruKKDGnvNQTne4GNzn46gSLnQG
         S68JV6Vxvm/bZV3+ZPbqTe4o+axDSiiy4yb14ztAoJG0N7eBwDyTshxoXJZamhWz82xM
         k9XhnSKBIkGEyu61UliCKgmL20+5FZP+gU11UOSUO+g5SIotlYUDf2FcGhJv4xfxSWEL
         8B30Tqt+YnpzgXo4yc3hqjgSLkmZ1mK4ov0lHI6ZNNyAMsJ9qogDJAuGI9CAEPTTC3xU
         prMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229094; x=1796833894;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        b=tPP8ntwdAroTxCmpjednm9OqDjN8GLuyDOorX5R+47lNPdwazDpMYYUfBo3HRxX9Dk
         gVZz/CX9si6WrOrD3TCEMo6L0DoJElrgm98s1ME8ySGMFdd2vWmnueyUUAkJHSCWQiN7
         fajceJ+Y0kYVz7AZfPLdK43z/2lr2o81PbcErtYUBUiaiWvWJrtuBDqoGirwBmwX7ExG
         rS5YETmbOMEMpDhL/NLrC55GJokCafnQ3j8ib9WpA5tbsjNMoOc05Nlb/sEgobzEOCZ/
         NoKysR1pCq3n0UWJNc0EGk0lJSdF1W3D58R626AIhpm5QW9zpkH0wh7zst4DaEFIkSkN
         yJQQ==
X-Forwarded-Encrypted: i=1; AL+hErH6N1RbDPIsO9cwGqZv+3vBKkaPWPBAA/3y5eYXbxhr+81KSVUhPvrC+SFJ7axkeX0iD8s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+f5AP6o22YCFBCTWICrGIa5mOEVgz42X1iCmRZRYWK7BvygCfT
	C21eAtF8EFHncEXfgBtXMq68NH6/GrveONXXzgNI9AhR+TFurtBUUWwtlpkIqVuiDF7ANZEf74r
	4lHo/7ho25vXPHJvaCWmm9PBsbpDljf3Xovn4cvcb
X-Gm-Gg: AZFdTZfbE2JqpRyACdr393mWUCgDyaZp/vTkNcYJFUBW/e5lK93MUpGB8rsXQ7+tWVR
	QTJ0ImJH2e0ecmKkTzju3emeFOw+zPVQ/fZ8NXdTAyBg+EVFdW0QEiB+xJdurkxAkNHs2PqiLgu
	nmIzElhjxsdNZaYe4qF9Vdg62RKr+0mxw9AjSQQF5KxVBocwLOjRF8toEJvXMmJcKySEXCDit1K
	OfBPdOKHTGgRxxJY9RrV2sBBLDLnvj8wCsa5/0uBWsatLTM+dJz8lzPS5gPIUBlJBu9Xazp0p2F
	020BRxCfdXCgsrpCqGc93IpwVabXjmmJvl7USLsDJ0CJK7LtflEoEmRiCOwwrkaO4ZrzcLZsBuZ
	ufCiSJULFsVUT3lxkiQyr1pS4BiBYci7IgJdCZeuUCWlJvpS4VGVSEuNWcLpSJD7msbSBU4ixDX
	Wz8KnQ8EuIlsky93Yt0oox27izH5jSFEns/zQ7Z89kn3UsJYOdJJMWAPbu3Tdvbp6QbHbF9Xf43
	lw7jRE8vrriSlDZ3aVL5+FIT7mbWw==
X-Received: by 2002:a17:907:3e28:b0:c41:7e99:c6c2 with SMTP id
 a640c23a62f3a-c513ac99405mr3465982866b.44.1796229093630; Wed, 02 Dec 2026
 08:31:33 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-13-jthoughton@google.com> <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
In-Reply-To: <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:30:56 -0500
X-Gm-Features: Aa3M54oQS7w0Heyity9UJMp4S69cBzFqeOLfKo2j1KCm6uehEmXFE-ZtTfarWAc
Message-ID: <CADrL8HWvH1C954Z7QS+CM1cBdS_xB6=8nfRMkfGZoG=Ly65m9g@mail.gmail.com>
Subject: Re: [PATCH v2 12/12] uaccess: Refuse and warn on unchecked user
 accesses without an mm
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 11:10=E2=80=AFAM Christophe Leroy (CS GROUP)
<chleroy@kernel.org> wrote:
> Le 02/12/2026 =C3=A0 03:39, James Houghton a =C3=A9crit :
> > __copy_{from,to}_user() and __copy_{from,to}_user_inatomic() don't call
> > access_ok(): they rely on the caller having called it earlier. That
> > earlier check may have happened in a different context, e.g. KVM checks
> > a guest's memory slots when they are set up, and then accesses them
> > through __copy_{from,to}_user() from whichever task happens to run the
> > vCPU, or to tear down the VM. So the check in access_ok() doesn't cover
> > these accesses.
> >
> > Add uaccess_should_fail(), which combines the NULL current->mm check
> > with the existing should_fail_usercopy() fault injection, and use it in
> > place of should_fail_usercopy() in __copy_{from,to}_user() and
> > __copy_to_user_inatomic(). __copy_from_user_inatomic() never called
> > should_fail_usercopy(), so only add the NULL mm check there, rather tha=
n
> > start injecting failures that some of its callers don't expect, e.g.
> > __wp_page_copy_user() warns if the copy fails twice.
> >
>
> Instead, shouldn't we try to get rid of this unchecked user accesses
> completely ? Linus started already to try and get rid of __get_user()
> and __put_user() completely. Shouldn't we continue in that direction ?

Yes! I am working on this (Arnd suggested it too[1]). From the cover letter=
:

 - Patch 12 adds the check to the unchecked accessors,
   __copy_{from,to}_user() and __copy_{from,to}_user_inatomic(), which
   rely on an access_ok() done beforehand, possibly from a different
   context. This is the path KVM's guest memory accessors took. I'm
   preparing a separate series that removes these accessors, as Arnd
   suggested, after which these checks can go away. I've uploaded a
   draft here[3].

  [3] https://github.com/48ca/linux/tree/no-unchecked-uaccess

The series itself is quite long and touches callers all over the
kernel. I'd prefer to tackle it after this series. :)

[1] https://lore.kernel.org/lkml/32fad21b-5bad-4640-97df-ef0f638cd9e9@app.f=
astmail.com/
