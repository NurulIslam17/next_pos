import { useState } from 'react';
import { FiEye, FiEyeOff, FiLogIn } from 'react-icons/fi';
import { Link, Navigate } from 'react-router-dom';
import { useAuth } from '../auth';
import logo from '../../assets/bdLogoTraa.png';

const ORG_NAME = 'সমাজসেবা অধিদপ্তর';
const ORG_SUBTITLE = 'গণপ্রজাতন্ত্রী বাংলাদেশ সরকার';

const features = [
    { title: 'দ্রুত বিক্রয়', text: 'স্ক্যান করে মুহূর্তেই বিল তৈরি করুন।' },
    { title: 'একাধিক বিক্রয়কেন্দ্র', text: '৮টি বিক্রয়কেন্দ্র, একটি ড্যাশবোর্ড।' },
    { title: 'সরাসরি মজুদ', text: 'পণ্যের মজুদ সবসময় হালনাগাদ।' },
];

function BrandIcon({ className = 'h-14 w-14' }) {
    return <img src={logo} alt="গণপ্রজাতন্ত্রী বাংলাদেশ সরকারের মনোগ্রাম" className={`${className} object-contain`} />;
}

export default function Login() {
    const { user, login } = useAuth();
    const [email, setEmail] = useState('');
    const [password, setPassword] = useState('');
    const [showPassword, setShowPassword] = useState(false);
    const [error, setError] = useState('');
    const [isSubmitting, setIsSubmitting] = useState(false);

    if (user) {
        return <Navigate to="/dashboard" replace />;
    }

    const handleSubmit = async (event) => {
        event.preventDefault();
        setError('');
        setIsSubmitting(true);
        try {
            await login(email, password);
        } catch (e) {
            setError(e.errors?.email?.[0] ?? e.message);
        } finally {
            setIsSubmitting(false);
        }
    };

    const inputClass =
        'w-full rounded-lg border border-slate-300 bg-white py-2.5 pl-10 pr-3 text-sm placeholder:text-slate-400 focus:border-emerald-500 focus:outline-none focus:ring-2 focus:ring-emerald-500/20';

    return (
        <div className="flex min-h-screen">
            {/* Brand panel */}
            <div className="relative hidden w-1/2 overflow-hidden bg-gradient-to-br from-emerald-700 via-emerald-800 to-slate-900 text-white lg:flex lg:flex-col lg:justify-between lg:p-12">
                <div className="absolute -right-24 -top-24 h-80 w-80 rounded-full bg-white/5" />
                <div className="absolute -bottom-32 -left-20 h-96 w-96 rounded-full bg-emerald-300/10" />

                <div className="relative flex items-center gap-3">
                    <BrandIcon />
                    <div>
                        <div className="text-xl font-semibold leading-tight">{ORG_NAME}</div>
                        <div className="text-xs text-emerald-100">{ORG_SUBTITLE}</div>
                    </div>
                </div>

                <div className="relative flex items-center justify-center py-6">
                    <img src="/pos-software.svg" alt="Point of sale dashboard with sales chart, receipt and payment confirmation" className="w-full max-w-xl drop-shadow-2xl" />
                </div>

                <div className="relative space-y-6">
                    <div>
                        <h2 className="text-2xl font-semibold leading-tight">সকল বিক্রয়কেন্দ্র পরিচালনা এক জায়গা থেকে।</h2>
                        <p className="mt-2  text-emerald-100">বিক্রয়, পণ্য ও মজুদ — সব শাখায় সহজ, দ্রুত ও সমন্বিত ব্যবস্থাপনা।</p>
                    </div>
                    <ul className="grid grid-cols-3 gap-4">
                        {features.map((feature) => (
                            <li key={feature.title} className="rounded-xl bg-white/10 p-4 ring-1 ring-white/10">
                                <div className="text-sm font-semibold">{feature.title}</div>
                                <div className="mt-1 text-xs text-emerald-100">{feature.text}</div>
                            </li>
                        ))}
                    </ul>
                </div>
            </div>

            {/* Form panel */}
            <div className="flex flex-1 items-center justify-center bg-slate-50 px-6 py-12">
                <div className="w-full max-w-sm">
                    <div className="mb-8 flex items-center gap-3 lg:hidden">
                        <BrandIcon className="h-12 w-12" />
                        <div>
                            <div className="text-lg font-semibold leading-tight">{ORG_NAME}</div>
                            <div className="text-xs text-slate-500">{ORG_SUBTITLE}</div>
                        </div>
                    </div>

                    <Link to="/" className="mb-5 inline-block text-sm font-medium text-emerald-600 transition hover:text-emerald-500">
                        ← হোমে ফিরে যান
                    </Link>

                    <h1 className="text-2xl font-semibold tracking-tight">স্বাগতম</h1>
                    <p className="mt-1 text-sm text-slate-500">আপনার রেজিস্টারে প্রবেশ করতে সাইন ইন করুন।</p>

                    <form onSubmit={handleSubmit} className="mt-8 space-y-5">
                        {error && (
                            <div role="alert" className="rounded-lg border border-red-200 bg-red-50 px-3 py-2 text-sm text-red-700">
                                {error}
                            </div>
                        )}

                        <label className="block text-sm font-medium">
                            ইমেইল
                            <div className="relative mt-1.5">
                                <svg className="pointer-events-none absolute left-3 top-1/2 h-5 w-5 -translate-y-1/2 text-slate-400" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round">
                                    <rect x="3" y="5" width="18" height="14" rx="2" />
                                    <path d="M3 7l9 6 9-6" />
                                </svg>
                                <input type="email" required autoFocus autoComplete="username" placeholder="you@shop.com" value={email} onChange={(e) => setEmail(e.target.value)} className={inputClass} />
                            </div>
                        </label>

                        <label className="block text-sm font-medium">
                            পাসওয়ার্ড
                            <div className="relative mt-1.5">
                                <svg className="pointer-events-none absolute left-3 top-1/2 h-5 w-5 -translate-y-1/2 text-slate-400" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round">
                                    <rect x="4" y="11" width="16" height="9" rx="2" />
                                    <path d="M8 11V8a4 4 0 018 0v3" />
                                </svg>
                                <input type={showPassword ? 'text' : 'password'} required autoComplete="current-password" placeholder="••••••••" value={password} onChange={(e) => setPassword(e.target.value)} className={`${inputClass} pr-11`} />
                                <button type="button" onClick={() => setShowPassword(!showPassword)} aria-label={showPassword ? 'পাসওয়ার্ড লুকান' : 'পাসওয়ার্ড দেখান'} className="absolute right-3 top-1/2 -translate-y-1/2 text-slate-400 hover:text-slate-700">
                                    {showPassword ? <FiEyeOff className="h-5 w-5" /> : <FiEye className="h-5 w-5" />}
                                </button>
                            </div>
                        </label>

                        <button type="submit" disabled={isSubmitting} className="flex w-full items-center justify-center gap-2 rounded-lg border border-emerald-600 bg-emerald-600 px-4 py-2.5 font-medium text-white shadow-sm shadow-emerald-600/30 transition hover:bg-emerald-500 focus:outline-none focus:ring-2 focus:ring-emerald-500 focus:ring-offset-2 disabled:opacity-60">
                            {isSubmitting ? <span className="h-4 w-4 animate-spin rounded-full border-2 border-white/40 border-t-white" /> : <FiLogIn className="h-4 w-4" />}
                            {isSubmitting ? 'সাইন ইন হচ্ছে…' : 'সাইন ইন'}
                        </button>
                    </form>

                    <p className="mt-8 text-center text-xs text-slate-400">© {new Date().getFullYear()} {ORG_NAME} · সর্বস্বত্ব সংরক্ষিত</p>
                </div>
            </div>
        </div>
    );
}
